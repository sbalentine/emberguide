# EmberGuide local Swift worker

On macOS, double-click **Run-Qwen.command** in Finder. The launcher opens a local dashboard and runs the queue for up to four hours. It needs Xcode, Python 3.9+, the LM Studio CLI and the downloaded qwen/qwen4-35b-a3b model with xhigh support. It reuses a running model, or starts the server on 127.0.0.1:1234 and loads the model with a 16K context if needed. It leaves the model loaded. To reclaim memory after the worker exits, run `lms unload qwen/qwen4-35b-a3b`.

Run these commands from ios/Qwen in Terminal.

| Command | Purpose |
| --- | --- |
| `python3 worker.py --status` | Refresh the offline dashboard |
| `python3 worker.py --start --check` | Check model and Swift baseline, starting the service if needed |
| `python3 worker.py --start --once` | Process one task with up to three attempts |
| `python3 worker.py --review-only` | Test the package and check the iOS target without model calls |
| `python3 -m unittest -v test_worker` | Exercise launcher logic with mocked model responses |

The worker reads baseline.json and tasks.json from this checkout. Append new tasks with unique IDs and component names while the worker is idle. Keep reviewed definitions stable. The ignored .run directory holds queue state, attempts, logs and EmberGuide-Status.html. Resume by starting the launcher again. The worker needs a local Terminal session that permits loopback connections and macOS sandbox-exec. The launcher makes no changes to Codex permissions.

Each prompt includes a Ruby excerpt, the task contract and any previous attempt diagnostics. Tests run in a staged Core copy under a separate macOS sandbox. The worker adds only new Swift source and test files after both the package tests and iOS type check pass. Review the diff before integrating components. It never commits or pushes. The older snapshot and its dashboard are independent.
