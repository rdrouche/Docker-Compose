ui            = true
api_addr      = "{{ OPENBAO_URL | https://bao.domain.tld }}"
cluster_addr  = "http://127.0.0.1:8201"
disable_mlock = true

storage "raft" {
  path    = "/openbao/file"
  node_id = "bao1"
}

listener "tcp" {
  address     = "0.0.0.0:8200"
  tls_disable = true
}

audit "file" "journal" {
  description = "Qui a lu quoi"
  options {
    file_path = "/openbao/file/audit.log"
  }
}
