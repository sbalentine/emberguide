import json
import time
import unittest
from unittest.mock import patch
from urllib.error import URLError

import worker


def models(loaded):
    instances = [{"id": worker.model}] if loaded else []
    return {"models": [{"key": worker.model, "loaded_instances": instances}]}


class WorkerTests(unittest.TestCase):
    def setUp(self):
        worker.deadline = time.monotonic() + 60

    @patch("worker.subprocess.run")
    @patch("worker.local", return_value=models(True))
    def test_reuses_loaded_model(self, local, run):
        self.assertEqual(worker.ensure_model(True)[1]["id"], worker.model)
        run.assert_not_called()

    @patch("worker.subprocess.run")
    @patch("worker.local", side_effect=[URLError(ConnectionRefusedError()),
                                       URLError(ConnectionRefusedError()), models(False), models(True)])
    @patch("worker.time.sleep")
    def test_starts_loopback_and_loads_once(self, sleep, local, run):
        worker.ensure_model(True)
        server, load = [entry.args[0][1:] for entry in run.call_args_list]
        self.assertEqual(server, ["server", "start", "--bind", "127.0.0.1", "--port", "1234"])
        self.assertEqual(load[:4], ["load", worker.model, "--identifier", worker.model])
        sleep.assert_called_once_with(1)

    @patch("worker.subprocess.run")
    @patch("worker.local", side_effect=URLError(PermissionError()))
    def test_permission_denial_does_not_launch(self, local, run):
        with self.assertRaises(URLError):
            worker.ensure_model(True)
        run.assert_not_called()

    @patch("worker.subprocess.run")
    @patch("worker.local", return_value=models(False))
    def test_check_does_not_load(self, local, run):
        with self.assertRaises(RuntimeError):
            worker.ensure_model()
        run.assert_not_called()

    def test_queue_references_and_files(self):
        for name in worker.baseline.values():
            self.assertTrue((worker.core / "Sources" / (name + ".swift")).is_file())
            self.assertTrue((worker.core / "Tests/EmberGuideCoreTests" / (name + "Tests.swift")).is_file())
        for task in json.loads((worker.here / "tasks.json").read_text()):
            text = (worker.root / task["reference"]).read_text().splitlines()
            lo, hi = task["lines"]
            self.assertTrue(1 <= lo <= hi <= len(text))
            self.assertNotIn(task["name"], worker.baseline.values())

    def test_rejects_extra_import(self):
        task = json.loads((worker.here / "tasks.json").read_text())[0]
        source = "public enum " + task["name"] + " { " + task["signature"] + " { return true } }"
        tests = "\n// TESTS\nfunc testEdgeCase() { XCTAssertTrue(true) }"
        with self.assertRaises(ValueError):
            worker.fragments(task, "import Darwin\n" + source + tests)
        _, wrapped = worker.fragments(task, source + tests)
        for check in task["checks"]:
            self.assertIn(check, wrapped)
