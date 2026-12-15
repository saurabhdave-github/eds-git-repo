# Report whether /etc/ssh/sshd_config is looser than the baseline allows.
{% set info = salt['eds_audit.check_mode']('/etc/ssh/sshd_config', '0644') %}

{% if not info.exists %}
eds_sshd_config_missing:
  test.succeed_without_changes:
    - name: sshd_config not present on this host, nothing to audit
{% elif info.compliant %}
eds_sshd_config_ok:
  test.succeed_without_changes:
    - name: sshd_config mode {{ info.mode }} is within the allowed 0644
{% else %}
eds_sshd_config_drift:
  test.fail_without_changes:
    - name: sshd_config mode {{ info.mode }} is looser than 0644
{% endif %}
