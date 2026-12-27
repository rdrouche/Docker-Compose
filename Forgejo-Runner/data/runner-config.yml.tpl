# Configuration complète : docker run --rm code.forgejo.org/forgejo/runner:13 forgejo-runner generate-config
log:
  level: info
  job_level: info

runner:
  file: .runner
  capacity: {{ RUNNER_CAPACITY | 1 }}
  timeout: 3h
  shutdown_timeout: 3h
  labels:
    - docker:docker://data.forgejo.org/oci/node:lts
    - docker-cli:docker://code.forgejo.org/oci/docker:cli
    - node:docker://code.forgejo.org/oci/node:lts

cache:
  enabled: true

container:
  network: "forgejo-runner"
  enable_ipv6: false
  privileged: false
  valid_volumes:
    - '**'
  docker_host: "automount"
  force_pull: false
  force_rebuild: false

server:
  connections:
    forgejo:
      url: {{ FORGEJO_URL | https://git.domain.tld/ }}
      uuid: {{ RUNNER_UUID }}
      token: {{ RUNNER_TOKEN }}
