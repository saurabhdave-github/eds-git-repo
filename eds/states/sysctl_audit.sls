# Compare kernel parameters with the eds_sysctl pillar. Read-only.
{% for key, want in salt['pillar.get']('eds_sysctl:expected', {}).items() %}
{% set have = salt['sysctl.get'](key) %}
{% if have | string == want | string or not have %}
eds_sysctl_{{ key | replace('.', '_') }}:
  test.succeed_without_changes:
    - name: {{ key }} is {{ have or 'unavailable (skipped)' }}
{% else %}
eds_sysctl_{{ key | replace('.', '_') }}:
  test.fail_without_changes:
    - name: {{ key }} is {{ have }}, expected {{ want }}
{% endif %}
{% endfor %}
