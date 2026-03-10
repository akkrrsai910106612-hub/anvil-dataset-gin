#!/bin/bash
set -e

cd /app

# Create test directory preserving original structure
mkdir -p tasks/task-5

cat > tasks/task-5/task_tests.py << 'ANVIL_TEST_CODE'
from pathlib import Path

def _find_file():
    candidates = [
        Path("/app/my-repo/examples/cors/main.go"),
        Path("/app/examples/cors/main.go"),
    ]
    for p in candidates:
        if p.exists():
            return p
    return candidates[0]

def test_cors_file_exists():
    p = _find_file()
    assert p.exists(), f"{p} should exist"

def test_cors_middleware_function_present():
    content = _find_file().read_text()
    assert "CORSMiddleware" in content

def test_allow_origin_present():
    content = _find_file().read_text()
    assert "Access-Control-Allow-Origin" in content

def test_allow_methods_present():
    content = _find_file().read_text()
    assert "Access-Control-Allow-Methods" in content

def test_data_route_present():
    content = _find_file().read_text()
    assert "/data" in content

def test_server_port_present():
    content = _find_file().read_text()
    assert "8080" in content
ANVIL_TEST_CODE

python3 -m pytest -v tasks/task-5/task_tests.py 2>&1 || true
