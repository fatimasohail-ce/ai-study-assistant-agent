"""Exercise the actual HTTP handler with an injected AI response."""
import json
import threading
import unittest
from http.client import HTTPConnection
from http.server import ThreadingHTTPServer
from unittest.mock import patch
import backend

class HttpIntegrationTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.server = ThreadingHTTPServer(("127.0.0.1", 0), backend.Handler)
        cls.thread = threading.Thread(target=cls.server.serve_forever, daemon=True)
        cls.thread.start()

    @classmethod
    def tearDownClass(cls):
        cls.server.shutdown()
        cls.server.server_close()
        cls.thread.join()

    def request(self, method, path, body=None):
        conn = HTTPConnection("127.0.0.1", self.server.server_port, timeout=5)
        try:
            conn.request(method, path, body=body, headers={"Content-Type": "application/json"})
            response = conn.getresponse()
            raw = response.read()
            return response.status, json.loads(raw) if raw else None, response.getheader("Access-Control-Allow-Origin")
        finally:
            conn.close()

    def test_health(self):
        self.assertEqual(self.request("GET", "/health")[:2], (200, {"status": "ok"}))

    def test_success_over_http(self):
        original = backend.process_question
        with patch("backend.process_question", side_effect=lambda p: original(p, lambda q: (True, "Explanation"))):
            self.assertEqual(self.request("POST", "/ask", '{"question":"AI?"}')[:2],
                (200, {"success": True, "message": "Explanation"}))

    def test_invalid_json(self):
        self.assertEqual(self.request("POST", "/ask", "{")[0], 400)

    def test_blank_input(self):
        self.assertEqual(self.request("POST", "/ask", '{"question":" " }')[0], 400)

    def test_unknown_endpoint(self):
        self.assertEqual(self.request("GET", "/missing")[0], 404)

    def test_ai_unavailable(self):
        original = backend.process_question
        with patch("backend.process_question", side_effect=lambda p: original(p, lambda q: (False, "Unavailable"))):
            self.assertEqual(self.request("POST", "/ask", '{"question":"AI?"}')[0], 503)

    def test_cors_preflight(self):
        status, _, origin = self.request("OPTIONS", "/ask")
        self.assertEqual(status, 204)
        self.assertIsNotNone(origin)
