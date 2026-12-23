---
paths: ["tests/**"]
---
# Tests

- Start each test module with a one-line docstring.
- Name tests `test_<behaviour>`, annotate them `-> None`, and use plain `assert`.
- Use `tmp_path` and a fake model; no network in unmarked tests.
- Mark tests that call a real model or external API with `@pytest.mark.live`.
