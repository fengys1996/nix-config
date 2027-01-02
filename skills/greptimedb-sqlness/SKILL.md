---
name: greptimedb-sqlness
description: Run GreptimeDB SQLness tests, update sqlness-runner, or diagnose test failures.
---

# GreptimeDB SQLness

Run commands from the GreptimeDB repository root. Update an outdated runner before running the
tests relevant to the change.

## Check and update the runner

Run `sqlness-runner --version` and compare the version on `PATH` with `workspace.package.version`
in the root `Cargo.toml`. If the runner is missing, outdated, or lacks a required feature, install
or update it from the current trusted GreptimeDB checkout without asking for confirmation:

```bash
cargo install --path tests/runner --locked --force
```

After updating, verify which executable `PATH` resolves to and check its version. Reuse the
installed runner if its version matches and it supports the required features.

Do not downgrade the global runner just to match an older branch. When reviewing an external PR
or testing unmerged runner changes, use `cargo sqlness` from the checkout instead of installing
the code under review globally.

## Run tests

Build GreptimeDB from the current checkout, then run the matching tests:

```bash
cargo build --bin greptime -p cmd
sqlness-runner bare -c ./tests/cases/ -t '<filter>' -j 4 --bins-dir ./target/debug/
```

Replace `<filter>` with a regular expression matching the test names. Omit `-t` only when running
the full suite. If you use a custom build directory, point `--bins-dir` to the directory containing
the `greptime` binary. If the global runner is unavailable, replace `sqlness-runner` with
`cargo sqlness` in the command above.

## Verify results

Confirm that the intended tests ran. Zero matching tests is not a pass.

For failures, distinguish code regressions from intended behavior changes, runner incompatibilities,
and environment issues. Explain why the actual output differs from the expected output before
updating expectations. Never update them just to make a test pass.
