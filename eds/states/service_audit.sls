# Services in eds_services:must_run have to be running, must_not_run must not be.
# Services that are not installed are skipped rather than reported as failures.
{% for name in salt['pillar.get']('eds_services:must_run', []) %}
{% if salt['service.available'](name) %}
{% if salt['service.status'](name) %}
eds_service_running_{{ name }}:
  test.succeed_without_changes:
    - name: {{ name }} is running
{% else %}
eds_service_running_{{ name }}:
  test.fail_without_changes:
    - name: {{ name }} should be running but is not
{% endif %}
{% endif %}
{% endfor %}

{% for name in salt['pillar.get']('eds_services:must_not_run', []) %}
{% if salt['service.available'](name) and salt['service.status'](name) %}
eds_service_forbidden_{{ name }}:
  test.fail_without_changes:
    - name: {{ name }} is running but must not be
{% else %}
eds_service_forbidden_{{ name }}:
  test.succeed_without_changes:
    - name: {{ name }} is not running
{% endif %}
{% endfor %}
