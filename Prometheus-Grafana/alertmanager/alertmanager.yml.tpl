global:
  smtp_smarthost: "{{ SMTP_HOST | smtp.domain.tld }}:{{ SMTP_PORT | 587 }}"
  smtp_from: "{{ SMTP_FROM | supervision@domain.tld }}"
  smtp_auth_username: "{{ SMTP_USER | }}"
  smtp_auth_password: "{{ SMTP_PASSWORD | }}"

route:
  receiver: equipe
  group_by: [alertname]
  group_wait: 30s
  group_interval: 5m
  repeat_interval: 4h

receivers:
  - name: equipe
    email_configs:
      - to: "{{ ALERT_TO | admin@domain.tld }}"
        send_resolved: true
