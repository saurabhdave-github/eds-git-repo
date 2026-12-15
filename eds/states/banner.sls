# The only state in this folder that writes. It stays inside /tmp/eds.
{% set banner = salt['pillar.get']('eds_banner', {}) %}

eds_banner_dir:
  file.directory:
    - name: /tmp/eds
    - mode: '0755'

eds_banner_file:
  file.managed:
    - name: {{ banner.get('path', '/tmp/eds/banner.txt') }}
    - mode: '0644'
    - contents: |
        {{ banner.get('text', 'Authorized use only.') | indent(8) }}
    - require:
      - file: eds_banner_dir
