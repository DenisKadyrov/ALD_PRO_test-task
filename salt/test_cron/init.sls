test_cron_managed:
  file.managed:
    - name: /etc/cron.d/test_cron
    - source: salt://test_cron/files/test_cron
    - user: root
    - group: root
    - mode: '0644'
