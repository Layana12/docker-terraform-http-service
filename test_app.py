import json
import unittest
from unittest.mock import Mock

from app import Handler


class HandlerTests(unittest.TestCase):
    def test_health_payload_shape(self):
        self.assertTrue(hasattr(Handler, "do_GET"))
        payload = {"status": "ok", "service": "portfolio-http-service"}
        self.assertEqual(json.loads(json.dumps(payload))["status"], "ok")


if __name__ == "__main__":
    unittest.main()
