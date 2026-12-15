# /etc/sudoers must not be writable or readable beyond its owner and group.
{% set info = salt['eds_audit.check_mode']('/etc/sudoers', '0440') %}

{% if info.exists and not info.compliant %}
eds_sudoers_drift:
  test.fail_without_changes:
    - name: /etc/sudoers mode {{ info.mode }} is looser than 0440
{% else %}
eds_sudoers_ok:
  test.succeed_without_changes:
    - name: /etc/sudoers is within 0440 or absent
{% endif %}
