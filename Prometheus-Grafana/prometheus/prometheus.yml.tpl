global:
  scrape_interval: 30s
  evaluation_interval: 30s

rule_files:
  - regles/*.yml

alerting:
  alertmanagers:
    - static_configs:
        - targets: ["alertmanager:9093"]

scrape_configs:
  - job_name: prometheus
    static_configs:
      - targets: ["localhost:9090"]

  - job_name: serveurs
    static_configs:
      - targets: ["172.17.0.1:9100"]
        labels: { instance: "{{ SERVER_NAME | srv-docker-01 }}" }
      # un autre serveur, avec node-exporter
      #- targets: ["192.168.10.12:9100"]
      #  labels: { instance: srv-web-02 }

  - job_name: conteneurs
    static_configs:
      - targets: ["cadvisor:8080"]

  - job_name: sites
    metrics_path: /probe
    params:
      module: [http_2xx]
    static_configs:
      - targets:
          - "{{ PROBE_URL | https://www.domain.tld }}"
    relabel_configs:
      - source_labels: [__address__]
        target_label: __param_target
      - source_labels: [__param_target]
        target_label: instance
      - target_label: __address__
        replacement: blackbox:9115
