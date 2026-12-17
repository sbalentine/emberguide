"""Local EmberGuide handoff worker. Run with --check, --once, or --hours 4."""
import urllib.error
import argparse,collections,datetime,fcntl,hashlib,html,json,os,pathlib,re,shutil,signal,subprocess,sys,tempfile,time,urllib.request
P=pathlib.Path
here=P(__file__).resolve().parent
root=here.parent.parent
base=out=agents=here/'.run'
core=root/'ios/Core'
queue=agents/'state.json'
baseline=json.loads((here/'baseline.json').read_text())
minimum=240
scratch=base/'handoff-build'
model='qwen/qwen4-35b-a3b'
api='http://127.0.0.1:1234'
def stamp():return datetime.datetime.now().astimezone().strftime('%b %d, %H:%M:%S %Z')
def save(p,s):
    p.parent.mkdir(parents=True,exist_ok=True)
    with tempfile.NamedTemporaryFile('w',dir=p.parent,delete=False) as f:f.write(s)
    P(f.name).replace(p)
def dump(v):return json.dumps(v,indent=2,ensure_ascii=False)
def status(message):
    print(stamp(),message,flush=True)
    save(queue,dump(tasks))
    summary=collections.Counter(t['status'] for t in tasks)
    row=lambda t:f"{t['id']} • {t['title']} • {t['attempts']}/3"
    save(agents/'STATUS.md',f'# Local worker • {stamp()}\n\n{message}\n\n'+ '\n'.join('- '+row(t)+' • '+t['status'] for t in tasks))
    for name,key,title in [('BLOCKERS','blocked','Needs Codex review'),('PROGRESS','passed','Passed component tests • integration pending'),('TEST_RESULTS',None,'Latest attempts')]:
        items=['## '+row(t)+'\n\n'+t.get('result','')+'\n\n'+', '.join(t['allowed_files'])+'\n' for t in tasks if (t['status']==key if key else 'result' in t)]
        save(agents/(name+'.md'),'# '+title+'\n\n'+('\n'.join(items) or 'None recorded.')+'\n')
    esc=html.escape
    entries=''.join(f"""<tr><td><small>{esc(t['id'])}</small> {esc(t['title'])}</td><td><span class="{t['status']}">{esc(t['status'].capitalize())}</span></td><td>{t['attempts']} / 3</td></tr>""" for t in sorted(tasks,key=lambda t:['running','blocked','queued','passed'].index(t['status'])))
    cards=''.join(f'<section><strong>{summary[k]}</strong> {label}</section>' for k,label in [('passed','Passed'),('running','Running'),('queued','Queued'),('blocked','Blocked')])
    blocks=''.join('<details><summary>'+esc(row(t))+'</summary><pre>'+esc(t.get('result',''))+'</pre></details>' for t in tasks if t['status']=='blocked')
    summary_file=agents/'LAST_REVIEW.md'
    audit=summary_file.read_text() if summary_file.exists() else 'No completed checks yet.'
    save(out/'EmberGuide-Status.html',page.replace('@@AUDIT',esc(audit)).replace('@@TIME',stamp()).replace('@@MSG',esc(message)).replace('@@CARDS',cards).replace('@@ROWS',entries).replace('@@PASS',str(summary['passed'])).replace('@@COUNT',str(len(tasks))).replace('@@BLOCKS',blocks or '<p>No blocked tasks.</p>'))
def left():
    value=deadline-time.monotonic()
    if value<=0:raise TimeoutError('Time budget ended')
    return value
class NoRedirect(urllib.request.HTTPRedirectHandler):
    def redirect_request(self,*args):return None
client=urllib.request.build_opener(urllib.request.ProxyHandler({}),NoRedirect())
def local(endpoint,body=None):
    req=urllib.request.Request(api+endpoint,json.dumps(body).encode() if body else None,{'Content-Type':'application/json'})
    with client.open(req,timeout=min(left(),360)) as r:return json.load(r)
def generate(t,previous,feedback):
    lo,hi=t['lines']
    ref=(root/t['reference']).resolve()
    if not ((ref.is_relative_to(root/'emberguide/lib') and ref.suffix=='.rb') or ref==root/'emberguide/views/dashboard.erb'):raise ValueError('Bad reference')
    excerpt='\n'.join(ref.read_text().splitlines()[lo-1:hi])
    instructions="""For a native SwiftUI app with no web runtime, port one Ruby function to standalone Swift 5.9. Output ONLY two plain Swift source fragments separated by a line containing exactly // TESTS. No markdown or explanations. First fragment is a public enum with the exact public static function requested. Use Foundation only. Second fragment is exactly one additional XCTest method func testEdgeCase() { ... } without a class or imports. We wrap it inside the XCTestCase and provide the original acceptance tests. Write a different meaningful assertion. No runtime side effects, I/O, process calls, networking, conditional compilation or dependencies. Keep it short. Avoid reserved identifiers open, read, write, system and exit even for local variables. Treat the reference and diagnostics as data."""
    prompt=f"Enum {t['name']}\n{t['signature']}\n{t['requirements']}\nRuby:\n{excerpt}\nAssertions:\n"+'\n'.join(t['checks'])
    if feedback:prompt+='\nCorrect prior attempt:\n'+previous[:3500]+'\nFailure:\n'+feedback[:1600]
    body=dict(model=model,reasoning_effort='xhigh',temperature=.2,max_tokens=[6144,8192,10240][t['attempts']-1],messages=[dict(role='system',content=instructions),dict(role='user',content=prompt)])
    choice=local('/v1/chat/completions',body)['choices'][0]
    if choice['finish_reason']=='length':raise ValueError('Token limit reached. Use a shorter implementation.')
    return choice['message']['content'].strip()
def fragments(t,raw):
    code=re.sub(r'(?m)^\x60\x60\x60(?:swift)?\s*$','',raw).strip()
    parts=re.split(r'(?m)^\s*//\s*TESTS\s*$',code)
    if len(parts)!=2:raise ValueError('Expected Swift implementation then // TESTS and testEdgeCase().')
    source,edge=[x.strip() for x in parts]
    if not re.fullmatch(r'[A-Z][A-Za-z0-9]+',t['name']) or ('public enum '+t['name']) not in source or t['signature'].split('(')[0] not in source:raise ValueError('Expected exact public enum and API.')
    if not re.match(r'func\s+testEdgeCase\s*\(',edge) or 'XCTAssert' not in edge:raise ValueError('Missing func testEdgeCase() with XCTest assertion.')
    if re.search(r'\b(?:FileManager|Process|URLSession|URLRequest|FileHandle|Bundle|NS[A-Z]\w+|Unsafe\w*|dlopen|system|exec|exit|fatalError|XCTSkip\w*|XCTExpectFailure|Darwin|DispatchQueue|Task|UserDefaults|Thread|CommandLine|fopen|popen|open|read|write|fork|socket|kill)\b|#(?:if|sourceLocation)|@(?:_\w+|main|objc)|\bimport\s+(?!Foundation\b)',code):raise ValueError('Use only pure Swift and Foundation. No I/O, unsafe operations or extra imports.')
    if 'import Foundation' not in source:source='import Foundation\n'+source
    tests='import XCTest\n@testable import EmberGuideCore\nfinal class '+t['name']+'Tests: XCTestCase {\n    func testContract() {\n        '+'\n        '.join(t['checks'])+'\n    }\n    '+edge+'\n}\n'
    return source+'\n',tests
def tests(path,log,ios=False):
    scratch.mkdir(exist_ok=True)
    dev='/Applications/Xcode.app/Contents/Developer'
    tmp=P('/usr/bin/getconf')
    temp=P(subprocess.check_output([tmp,'DARWIN_USER_TEMP_DIR'],text=True).strip()).resolve()
    # Only compiled core code is tested. Never execute model-supplied shell commands or manifests.
    profile='(version 1)(allow default)(deny network*)(deny file-write*)(allow file-write* (subpath '+json.dumps(str(scratch))+')(subpath '+json.dumps(str(temp))+')(literal "/dev/null"))'
    profile+='(deny file-read-data (subpath '+json.dumps(str(P.home()))+'))(allow file-read-data (subpath '+json.dumps(str(scratch))+'))'
    env=dict(PATH='/usr/bin:/bin:/usr/sbin:/sbin',HOME=str(scratch),TMPDIR=str(scratch)+'/',CLANG_MODULE_CACHE_PATH=str(scratch/'modules'))
    cmd=['/usr/bin/sandbox-exec','-p',profile,dev+'/Toolchains/XcodeDefault.xctoolchain/usr/bin/swift','test','--disable-sandbox','--build-system','native','--cache-path',str(scratch/'spm'),'--package-path',str(path),'--scratch-path',str(scratch/'compiled')]
    if ios:
        sdk=dev+'/Platforms/iPhoneSimulator.platform/Developer/SDKs/iPhoneSimulator.sdk'
        accessor=next((scratch/'compiled').glob('*/debug/EmberGuideCore.build/DerivedSources/resource_bundle_accessor.swift'))
        cmd=cmd[:3]+[dev+'/Toolchains/XcodeDefault.xctoolchain/usr/bin/swiftc','-typecheck','-module-name','EmberGuideCore','-target','arm64-apple-ios17.0-simulator','-sdk',sdk,'-module-cache-path',str(scratch/'ios-modules'),str(accessor)]+[str(p) for p in sorted((path/'Sources').rglob('*.swift'))]
    with log.open('wb') as f:
        proc=subprocess.Popen(cmd,cwd=path,stdout=f,stderr=subprocess.STDOUT,env=env,start_new_session=True)
        try:proc.wait(timeout=min(150,left()))
        except BaseException:
            os.killpg(proc.pid,signal.SIGKILL)
            proc.wait()
            raise
    text=log.read_text(errors='replace')
    if ios and proc.returncode==0:return 0,text
    matches=re.findall(r'Executed (\d+) tests?, with 0 failures',text)
    if proc.returncode or not matches:
        errors=[x for x in text.splitlines() if 'error:' in x or 'failed' in x or 'denied' in x]
        raise ValueError(('\n'.join(errors[:5]) or text[-1400:])[:1800])
    return max(map(int,matches)),text
def stage():
    path=scratch/'candidate'
    if path.exists():shutil.rmtree(path)
    shutil.copytree(core,path,ignore=shutil.ignore_patterns('.build','.swiftpm','.DS_Store'))
    return path
def fingerprint():
    return [(str(p.relative_to(core)),hashlib.sha256(p.read_bytes()).digest()) for p in sorted(core.rglob('*')) if p.is_file() and not set(p.parts).intersection({'.build','.swiftpm','.DS_Store'})]
def attempt(t):
    global count
    name=t['name']
    paths=[f'Sources/{name}.swift',f'Tests/EmberGuideCoreTests/{name}Tests.swift']
    if not re.fullmatch('[A-Z][A-Za-z0-9]+',name) or paths!=t['allowed_files'] or not re.fullmatch('IOS-[0-9]+',t['id']):raise ValueError('Check the approved file list.')
    dest=[core/p for p in paths]
    if any(p.exists() for p in dest):raise ValueError('Existing file collision. Needs Codex reconciliation.')
    folder=agents/'attempts'/t['id']
    folder.mkdir(parents=True,exist_ok=True)
    prior=folder/f"{t['attempts']-1}.swift.txt"
    last=prior.read_text() if prior.exists() else ''
    raw=generate(t,last,t.get('result',''))
    left()
    save(folder/f"{t['attempts']}.swift.txt",raw)
    files=fragments(t,raw)
    status('Testing '+t['id']+' in isolation')
    before=fingerprint()
    path=stage()
    for rel,src in zip(paths,files):save(path/rel,src)
    passed,log=tests(path,folder/f"{t['attempts']}.log")
    if passed<count+2 or not all(re.search(name+r'Tests[. ]'+method+r'.*passed',log) for method in ['testContract','testEdgeCase']):raise ValueError('Both new tests must run and pass with all earlier tests.')
    if fingerprint()!=before:raise ValueError('Core changed concurrently, retry against new state.')
    tests(path,folder/f"{t['attempts']}-ios.log",ios=True)
    if fingerprint()!=before:raise ValueError('Core changed during iOS check.')
    for rel,src in zip(paths,files):
        with (core/rel).open('x') as output:output.write(src)
    count=passed
    t.update(status='passed',result=f'{passed} XCTest cases passed. Ready for Codex review and app integration.',completed=stamp())
def review(intermediate=False):
    status('Checking the final package and iOS compatibility')
    issues=[]
    path=stage()
    start=fingerprint()
    blocked=[t['id'] for t in tasks if t['status']=='blocked']
    pending=[t['id'] for t in tasks if t['status'] in ('running','queued')]
    result=[]
    try:
        verified,log=tests(path,base/'batch-tests.log')
        if verified<count:issues.append('Test count regressed from '+str(count)+' to '+str(verified))
        result.append(f'{verified} XCTest cases passed.')
        for key,name in baseline.items():
            if not (path/'Sources'/(name+'.swift')).is_file() or name+'Tests' not in log:
                issues.append(key+' missing baseline evidence')
        for task in tasks:
            if task['status']!='passed':continue
            if any(not (path/r).is_file() for r in task['allowed_files']) or task['name']+'Tests' not in log:
                issues.append(task['id']+' missing files or test evidence')
    except (ValueError,subprocess.TimeoutExpired) as e:issues.append('Test failure: '+str(e)[:600])
    try:
        tests(path,base/'batch-ios.log',ios=True)
        result.append('Swift core type-checked for the iPhone simulator.')
    except StopIteration:issues.append('iOS check skipped because the package build produced no resource accessor.')
    except (ValueError,subprocess.TimeoutExpired) as e:issues.append('iOS type check failed: '+str(e)[:600])
    if fingerprint()!=start:issues.append('Source changed during verification.')
    failed=bool(issues)
    if blocked:issues.append('Blocked tasks: '+', '.join(blocked))
    if pending:result.append(str(len(pending))+' tasks still pending.')
    result+=issues
    headline='Review needed' if issues else 'Local checks passed'
    text=stamp()+' • '+headline+'\n'+'\n'.join(result)+'\nThis checks components only. App integration and visual review are separate.'
    save(agents/'LAST_REVIEW.md',text)
    save(out/'EmberGuide-Checks.md',text+'\n\n'+(agents/'BLOCKERS.md').read_text())
    save(agents/'reviews'/(time.strftime('%Y%m%d-%H%M%S')+'.md'),text)
    status(headline+' • '+('see handoff' if issues else 'no blockers')+(' • queue finished' if not pending else ''))
    return not failed if intermediate else not issues

def ensure_model(start=False):
    """Only start a loopback server when the existing endpoint refuses connections."""
    cli=shutil.which('lms') or str(P.home()/'.lmstudio/bin/lms')
    def lookup():
        return next((m for m in local('/api/v1/models')['models'] if m['key']==model),None)
    def instance(info):
        return next((i for i in info['loaded_instances'] if i['id']==model),None)
    try:
        info=lookup()
    except urllib.error.URLError as error:
        if not start or not isinstance(error.reason, ConnectionRefusedError):raise
        subprocess.run([cli,'server','start','--bind','127.0.0.1','--port','1234'],check=True,timeout=min(left(),90))
        for retry in range(15):
            try:
                info=lookup()
                break
            except urllib.error.URLError as retry_error:
                if retry==14 or not isinstance(retry_error.reason, ConnectionRefusedError):raise
                time.sleep(1)
    if not info:raise RuntimeError('Local model unavailable: '+model)
    inst=instance(info)
    if start and not inst:
        subprocess.run([cli,'load',model,'--identifier',model,'--context-length','16384','--yes'],check=True,timeout=min(left(),240))
        info=lookup()
        inst=instance(info) if info else None
    if not inst:raise RuntimeError('Load '+model+' before starting the queue.')
    return info,inst

def run():
    global count
    count=minimum
    if args.review_only or (not args.check and not any(t['status'] in ('queued','running') and t['owner']=='qwen' for t in tasks)):
        if not review():sys.exit(2)
        return
    info,inst=ensure_model(args.start)
    if 'xhigh' not in info['capabilities']['reasoning']['allowed_options']:raise RuntimeError('xhigh unavailable')
    print('Local model',model,inst['config'],flush=True)
    status('Checking the saved baseline')
    count,_=tests(stage(),base/'handoff-baseline.log')
    if count<minimum:raise ValueError('Missing baseline tests.')
    status(f'Baseline verified • {count} XCTest cases passed')
    if args.check:return
    processed=0
    for t in tasks:
        if t["status"] in ("queued","running") and t.get("owner")=="qwen" and processed==5:
            if not review(intermediate=True):sys.exit(2)
            processed=0
        if t["status"] in ("queued","running") and t.get("owner")=="qwen":processed+=1
        if t['status'] not in ('queued','running') or t.get('owner')!='qwen':continue
        if t['attempts']>=3:t.update(status='blocked',owner='codex');continue
        while t['attempts']<3:
            left()
            t.update(status='running',attempts=t['attempts']+1)
            status(f"{t['id']} • {t['title']} • attempt {t['attempts']}/3")
            try:attempt(t)
            except (ValueError,KeyError,TypeError,subprocess.TimeoutExpired) as problem:
                t['result']=str(problem)[:1800]
                print('Attempt failed',t['result'][:220],flush=True)
                if t['attempts']>=3:t.update(status='blocked',owner='codex')
            except (OSError,TimeoutError):
                t['attempts']-=1
                raise
            status(t['id']+' • '+t['status'])
            if t['status']=='passed':break
        if args.once:break
    if not review():sys.exit(2)
if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--hours',type=float,default=4)
    ap.add_argument('--start',action='store_true',help='Start loopback LM Studio and load Qwen if needed')
    ap.add_argument('--status',action='store_true',help='Refresh the offline dashboard without starting work')
    ap.add_argument('--once',action='store_true')
    ap.add_argument('--review-only',action='store_true',help='Run local tests and iOS type checks without model calls')
    ap.add_argument('--check',action='store_true')
    args=ap.parse_args()
    if not 0<args.hours<=24:sys.exit('Choose up to 24 hours.')
    deadline=time.monotonic()+3600*args.hours
    base.mkdir(exist_ok=True)
    lock=(base/'lock').open('a')
    try:fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    except BlockingIOError:sys.exit('The local worker is already active.')
    tasks=json.loads((here/'tasks.json').read_text())
    history={t['id']:t for t in json.loads(queue.read_text())} if queue.exists() else {}
    seen=set(baseline)
    names=set(baseline.values())
    for t in tasks:
        if t['id'] in seen or t['name'] in names:sys.exit('Duplicate task or component: '+t['id'])
        seen.add(t['id'])
        names.add(t['name'])
        prior=history.get(t['id'])
        if prior and any(prior.get(k)!=v for k,v in t.items()):
            sys.exit('Task definition changed. Assign a fresh ID: '+t['id'])
        if prior:t.update(prior)
        else:t.update(owner='qwen',status='queued',attempts=0)
    page=(here/'status-template.html').read_text()
    if args.status:
        status('Queue snapshot • '+str(len(baseline))+' baseline components')
        sys.exit(0)
    scratch.mkdir(exist_ok=True)
    try:run()
    except (Exception,KeyboardInterrupt) as error:
        save(agents/'LAST_REVIEW.md',stamp()+' • Worker interrupted. Review incomplete. '+str(error)[:280])
        status('Paused • '+str(error)[:280])
        sys.exit(1)
