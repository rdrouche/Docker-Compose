cron: "{{ SYNC_CRON | */10 * * * * }}"
runOnStart: true
continueOnError: false

origin:
  url: {{ ORIGIN_URL | http://192.168.10.2 }}
  username: "{{ ORIGIN_USER | admin }}"
  password: "{{ ORIGIN_PASSWORD }}"

replicas:
  - url: {{ REPLICA_URL | http://192.168.10.3 }}
    username: "{{ REPLICA_USER | admin }}"
    password: "{{ REPLICA_PASSWORD }}"

api:
  port: 8080
  username: admin
  password: "{{ API_PASSWORD }}"

features:
  dhcp:
    serverConfig: false
    staticLeases: false
