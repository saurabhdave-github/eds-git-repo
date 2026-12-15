# Audit the account database files named in the eds_baseline pillar.
{% set wanted = ['/etc/passwd', '/etc/group', '/etc/shadow', '/etc/gshadow'] %}

{% for entry in salt['pillar.get']('eds_baseline:protected_files', []) if entry.path in wanted %}
{% set info = salt['eds_audit.check_mode'](entry.path, entry.mode) %}
{% if info.exists and not info.compliant %}
eds_account_file_{{ loop.index }}:
  test.fail_without_changes:
    - name: {{ entry.path }} mode {{ info.mode }} is looser than {{ entry.mode }}
{% else %}
eds_account_file_{{ loop.index }}:
  test.succeed_without_changes:
    - name: {{ entry.path }} is within {{ entry.mode }} or absent
{% endif %}
{% endfor %}
