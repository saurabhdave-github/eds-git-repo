# Protected files and the loosest mode each may have.
# A file is compliant when it has no permission bit beyond 'mode'.
eds_baseline:
  protected_files:
    - path: /etc/ssh/sshd_config
      mode: '0644'
    - path: /etc/passwd
      mode: '0644'
    - path: /etc/group
      mode: '0644'
    - path: /etc/shadow
      mode: '0640'
    - path: /etc/gshadow
      mode: '0640'
    - path: /etc/sudoers
      mode: '0440'
    - path: /etc/crontab
      mode: '0644'
    - path: /etc/hosts
      mode: '0644'
  world_writable_dirs:
    - /etc
    - /etc/ssh
    - /usr/local/bin
