"""The package and its modules import."""

from importlib import import_module

import pytest


@pytest.mark.parametrize("module", ["", ".agent", ".skills", ".subagents", ".tools"])
def test_module_imports(module: str) -> None:
    assert import_module(f"agents_package{module}").__doc__
