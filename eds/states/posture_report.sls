# One-line posture summary built by the eds_report custom module.
{% set posture = salt['eds_report.posture']() %}

{% if posture.healthy %}
eds_posture_healthy:
  test.succeed_without_changes:
    - name: {{ posture.minion }} healthy, {{ posture.baseline.compliant }}/{{ posture.baseline.total }} protected files compliant
{% else %}
eds_posture_unhealthy:
  test.fail_without_changes:
    - name: {{ posture.minion }} drifted={{ posture.baseline.drifted }} missing={{ posture.baseline.missing }} unexpected_ports={{ posture.unexpected_ports | join(',') or 'none' }}
{% endif %}
