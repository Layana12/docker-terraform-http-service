#!/usr/bin/env python3
"""
A tiny dependency-free HTTP service for Docker and Terraform practice.

Endpoints:
- GET /          basic service metadata
- GET /health   health check used by Docker/Kubernetes/cloud load balancers
- GET /env      selected runtime environment values
"""

from __future__ import annotations

import json
import os
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from typing import Any


SERVICE_NAME = os.getenv("SERVICE_NAME", "portfolio-http-service")
VERSION = os.getenv("VERSION", "1.0.0")
PORT = int(os.getenv("PORT", "8080"))


class Handler(BaseHTTPRequestHandler):
    def do_GET(self) -> None:
        routes: dict[str, Any] = {
            "/": {
                "service": SERVICE_NAME,
                "version": VERSION,
                "message": "Hello from a Dockerized Python HTTP service",
            },
            "/health": {"status": "ok", "service": SERVICE_NAME},
            "/env": {
                "service": SERVICE_NAME,
                "version": VERSION,
                "port": PORT,
                "environment": os.getenv("APP_ENV", "local"),
            },
        }

        payload = routes.get(self.path)
        if payload is None:
            self.send_json({"error": "not found", "path": self.path}, status=404)
            return
        self.send_json(payload)

    def send_json(self, payload: dict[str, Any], status: int = 200) -> None:
        body = json.dumps(payload, indent=2).encode("utf-8")
        self.send_response(status)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def log_message(self, fmt: str, *args: Any) -> None:
        print(f"{self.address_string()} - {fmt % args}")


def main() -> None:
    server = ThreadingHTTPServer(("0.0.0.0", PORT), Handler)
    print(f"Starting {SERVICE_NAME} on port {PORT}")
    server.serve_forever()


if __name__ == "__main__":
    main()
