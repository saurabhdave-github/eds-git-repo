# Fail when a regular file in a sensitive directory is writable by anyone.
{% set dirs = salt['pillar.get']('eds_baseline:world_writable_dirs', ['/etc']) %}
{% set found = salt['eds_audit.world_writable'](dirs) %}

{% if found %}
eds_world_writable_files:
  test.fail_without_changes:
    - name: "world-writable files found: {{ found | join(', ') }}"
{% else %}
eds_no_world_writable_files:
  test.succeed_without_changes:
    - name: no world-writable files in {{ dirs | join(', ') }}
{% endif %}
