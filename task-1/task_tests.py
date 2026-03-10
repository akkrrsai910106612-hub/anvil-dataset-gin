from pathlib import Path
import os

def _find_file():
    """Find the main.go file regardless of mount path."""
    candidates = [
        Path("/app/my-repo/examples/custom404/main.go"),
        Path("/app/examples/custom404/main.go"),
    ]
    for p in candidates:
        if p.exists():
            return p
    return candidates[0]  # return first for error message

def test_custom404_file_exists():
    """The custom404 example file exists as required."""
    p = _find_file()
    assert p.exists(), f"{p} should exist"

def test_noroute_handler_present():
    """NoRoute handler is defined as required."""
    content = _find_file().read_text()
    assert "NoRoute" in content

def test_returns_404_status():
    """Handler returns 404 status code as required."""
    content = _find_file().read_text()
    assert "StatusNotFound" in content or "404" in content

def test_message_field_present():
    """JSON response contains message field as required."""
    content = _find_file().read_text()
    assert "route not found" in content

def test_status_field_present():
    """JSON response contains status field as required."""
    content = _find_file().read_text()
    assert '"status"' in content

def test_ping_route_present():
    """A valid /ping route exists as required."""
    content = _find_file().read_text()
    assert "/ping" in content