server:
  listenAddress: ":80"
  exposedAddress: "{{ NETBIRD_URL | https://netbird.domain.tld }}:443"
  stunPorts:
    - 3478
  metricsPort: 9090
  healthcheckAddress: ":9000"
  logLevel: "info"
  logFile: "console"

  authSecret: "{{ NETBIRD_AUTH_SECRET }}"
  dataDir: "/var/lib/netbird"

  auth:
    issuer: "{{ NETBIRD_URL | https://netbird.domain.tld }}/oauth2"
    signKeyRefreshEnabled: true
    sessionCookieEncryptionKey: "{{ NETBIRD_COOKIE_KEY }}"
    dashboardRedirectURIs:
      - "{{ NETBIRD_URL | https://netbird.domain.tld }}/nb-auth"
      - "{{ NETBIRD_URL | https://netbird.domain.tld }}/nb-silent-auth"
    cliRedirectURIs:
      - "http://localhost:53000/"

  reverseProxy:
    trustedHTTPProxies:
      - "172.30.60.1/32"
    trustedPeers:
      - "172.30.60.1/32"

  store:
    engine: "sqlite"
    encryptionKey: "{{ NETBIRD_STORE_KEY }}"
