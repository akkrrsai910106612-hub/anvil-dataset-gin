#!/bin/bash
set -e

cd /app

# Create test directory preserving original structure
mkdir -p tasks/task-3

cat > tasks/task-3/task_tests.py << 'ANVIL_TEST_CODE'
from pathlib import Path

def _find_file():
    candidates = [
        Path("/app/my-repo/examples/ratelimit/main.go"),
        Path("/app/examples/ratelimit/main.go"),
    ]
    for p in candidates:
        if p.exists():
            return p
    return candidates[0]

def test_ratelimit_file_exists():
    p = _find_file()
    assert p.exists(), f"{p} should exist"

def test_ratelimiter_function_present():
    content = _find_file().read_text()
    assert "RateLimiter" in content

def test_429_status_present():
    content = _find_file().read_text()
    assert "429" in content or "StatusTooManyRequests" in content

def test_error_message_present():
    content = _find_file().read_text()
    assert "rate limit exceeded" in content

def test_api_route_present():
    content = _find_file().read_text()
    assert "/api" in content

def test_server_port_present():
    content = _find_file().read_text()
    assert "8080" in content
ANVIL_TEST_CODE

python3 -m pytest -v tasks/task-3/task_tests.py 2>&1 || true
