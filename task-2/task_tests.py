from pathlib import Path

def _find_file():
    candidates = [
        Path("/app/my-repo/examples/logging/main.go"),
        Path("/app/examples/logging/main.go"),
    ]
    for p in candidates:
        if p.exists():
            return p
    return candidates[0]

def test_logging_file_exists():
    """The logging example file exists as required."""
    p = _find_file()
    assert p.exists(), f"{p} should exist"

def test_request_logger_function_present():
    """RequestLogger middleware function is defined as required."""
    content = _find_file().read_text()
    assert "RequestLogger" in content

def test_middleware_registered():
    """Middleware is registered on the router as required."""
    content = _find_file().read_text()
    assert "Use(" in content

def test_hello_route_present():
    """GET /hello route exists as required."""
    content = _find_file().read_text()
    assert "/hello" in content

def test_hello_message_present():
    """Hello route returns correct JSON message as required."""
    content = _find_file().read_text()
    assert "hello world" in content

def test_server_port_present():
    """Server runs on port 8080 as required."""
    content = _find_file().read_text()
    assert "8080" in content