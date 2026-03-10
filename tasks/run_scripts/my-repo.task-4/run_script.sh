#!/bin/bash
set -e

cd /app

# Create test directory preserving original structure
mkdir -p tasks/task-4

cat > tasks/task-4/task_tests.py << 'ANVIL_TEST_CODE'
from pathlib import Path

def _find_file():
    candidates = [
        Path("/app/my-repo/examples/healthcheck/main.go"),
        Path("/app/examples/healthcheck/main.go"),
    ]
    for p in candidates:
        if p.exists():
            return p
    return candidates[0]

def test_healthcheck_file_exists():
    p = _find_file()
    assert p.exists(), f"{p} should exist"

def test_health_route_present():
    content = _find_file().read_text()
    assert "/health" in content

def test_ready_route_present():
    content = _find_file().read_text()
    assert "/ready" in content

def test_status_ok_present():
    content = _find_file().read_text()
    assert '"ok"' in content or "'ok'" in content

def test_ready_true_present():
    content = _find_file().read_text()
    assert "true" in content

def test_server_port_present():
    content = _find_file().read_text()
    assert "8080" in content
ANVIL_TEST_CODE

python3 -m pytest -v tasks/task-4/task_tests.py 2>&1 || true
