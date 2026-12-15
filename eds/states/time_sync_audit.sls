# Report whether the clock is synchronised. Read-only; skipped without timedatectl.
eds_time_sync:
  cmd.run:
    - name: test "$(timedatectl show -p NTPSynchronized --value)" = "yes"
    - onlyif: command -v timedatectl
