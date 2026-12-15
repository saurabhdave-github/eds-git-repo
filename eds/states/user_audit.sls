# Only the accounts in eds_users:allowed may have a login shell, and only one
# account may have uid 0.
{% set allowed = salt['pillar.get']('eds_users:allowed', []) %}
{% set max_root = salt['pillar.get']('eds_users:max_uid_zero', 1) %}
{% set login = [] %}
{% set root_count = [] %}
{% for entry in salt['user.getent']() %}
{% if entry.uid == 0 %}{% do root_count.append(entry.name) %}{% endif %}
{% if entry.shell not in ['/usr/sbin/nologin', '/sbin/nologin', '/bin/false', ''] and entry.name not in allowed %}
{% do login.append(entry.name) %}
{% endif %}
{% endfor %}

{% if login %}
eds_unexpected_login_accounts:
  test.fail_without_changes:
    - name: "accounts with a login shell that are not allowed: {{ login | join(', ') }}"
{% else %}
eds_login_accounts_ok:
  test.succeed_without_changes:
    - name: only allowed accounts have a login shell
{% endif %}

{% if root_count | length > max_root %}
eds_extra_uid_zero:
  test.fail_without_changes:
    - name: "more than {{ max_root }} account has uid 0: {{ root_count | join(', ') }}"
{% else %}
eds_uid_zero_ok:
  test.succeed_without_changes:
    - name: "uid 0 accounts: {{ root_count | join(', ') }}"
{% endif %}
