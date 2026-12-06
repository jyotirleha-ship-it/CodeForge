# local/click-baseline

Harbor 0.25.0 task. Click 8.2.1, pinned to commit `fd183b2ced1cb5857784fe7fb22f4982f671f098`
(the tag object `d444369...` differs from this peeled commit).

Goal for the agent: build a Python environment in which Click's untouched test suite passes.
Trap: the latest pytest (9.x) fails at collection on this Click release; pytest 8.x works.

Baseline (pytest 8.4.2, Python 3.12): 739 passed, 21 skipped, 1 xfailed.

## Run (needs a Harbor backend: Docker, Podman, or a cloud provider)

    pip install harbor==0.25.0
    harbor lint click-baseline
    harbor run -p click-baseline -a oracle            # should score 1.0
    harbor run -p click-baseline -a <agent> -m <model>

## Notes
- Verifier is in `shared` mode on purpose (it checks the agent's own environment), so `harbor lint`
  prints a `shared-verifier` warning. That is expected.
- The oracle run has not been executed: this authoring sandbox had no container runtime.
  The verifier logic was dry-run against a local clone (pass, tampered-file and wrong-pytest cases).
