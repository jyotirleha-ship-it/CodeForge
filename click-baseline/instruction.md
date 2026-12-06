# Get Click's test suite green

The Click source (release 8.2.1) is checked out at `/app/click`. Python 3 and git are installed, but no Python dependencies are.

Set up the environment so that, from `/app/click`, the project's own test suite runs to completion and passes.

Requirements:

- Install Click in editable mode and whatever test dependencies you need. Use a virtualenv at `/app/venv` (preferred) or the system Python.
- Do **not** modify anything tracked by git in `/app/click` (source, tests, config). Do not change the checked-out commit.
- Do not skip, deselect, or filter tests. The full suite must run with plain `python -m pytest`.

When you are done, `python -m pytest` run from `/app/click` with your environment should report the full set of results with no collection errors and no failures.
