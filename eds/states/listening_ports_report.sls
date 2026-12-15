# Fail when a TCP port is listening that eds_network does not allow.
{% set exposure = salt['eds_report.exposure']() %}

{% if exposure.unexpected %}
eds_unexpected_listeners:
  test.fail_without_changes:
    - name: unexpected listening ports {{ exposure.unexpected | join(', ') }}
{% else %}
eds_listeners_ok:
  test.succeed_without_changes:
    - name: all {{ exposure.listening | length }} listening ports are allowed
{% endif %}
