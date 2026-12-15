# Run every eds audit. Apply with: salt '<minion>' state.apply baseline test=True
include:
  - sshd_config_audit
  - passwd_shadow_audit
  - sudoers_audit
  - world_writable_scan
  - listening_ports_report
  - sysctl_audit
  - service_audit
  - user_audit
  - time_sync_audit
  - posture_report
