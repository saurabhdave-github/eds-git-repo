# Services that security automation expects to be running or stopped.
eds_services:
  must_run:
    - cron
    - ssh
    - rsyslog
  must_not_run:
    - telnet
    - rsh-server
    - vsftpd
