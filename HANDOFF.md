# Handoff

Newest section first. Each section records the repo state on that date and what
is left to do.

## 2026-12-05: first handoff

### State
- `main` is at `200571c` (2026-12-04, Dependabot grouping for minor and patch
  updates). The last code change is `db455a9` (#1, worker startup fix and
  registration-outcome tests).
- Flask web app (`app/`, `run_flask.py`) that serves the `.mobileconfig` UDID
  capture flow, a background worker (`worker/`) that registers devices through
  PyDunk, and a Discord bot (`bot/`). `ops/` holds the systemd units and the
  nginx site config. There are no GitHub workflows and nothing deploys on push.
- Tests: `pytest` in a Python 3.12 venv after `pip install -r requirements.txt`
  passes (5 tests, `tests/test_worker.py`).
- Open Dependabot PRs:
  - **#3** minor-and-patch group (Flask 3.1.3, python-dotenv 1.2.4,
    discord.py 2.7.1). It clears both open alerts (Flask low, python-dotenv
    medium). Checked locally on 2026-12-05: tests pass, `import app` works.
  - **#4** redis 5.0.7 to 8.2.0, a major bump and not a security fix.
- No open issues.

### Next steps
1. Merge #3.
2. Review #4 (redis 8) against the worker's Redis usage before merging, or
   close it.
3. `.env.example` lists the settings; real values stay out of the repo.
- 2026-12-26: added `scripts/ci_local.sh` (local gate: runs `tests/` with pytest in a throwaway venv); no CI exists. Run: `bash scripts/ci_local.sh`.
