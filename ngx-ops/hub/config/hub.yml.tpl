server:
  public_base_url: {{ HUB_PUBLIC_BASE_URL | https://hub.domain.tld }}
security:
  mfa_policy: {{ HUB_MFA_POLICY | required }}
  # autorise le hub à interroger des adresses privées
  allow_private_networks: {{ HUB_ALLOW_PRIVATE_NETWORKS | true }}
