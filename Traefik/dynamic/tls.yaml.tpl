tls:
  certificates:
    - certFile: /certs/{{ TLS_CERT_FILE | domaintld.crt }}
      keyFile: /certs/{{ TLS_KEY_FILE | domaintld.key }}
  stores:
    default:
      defaultCertificate:
        certFile: /certs/{{ TLS_CERT_FILE | domaintld.crt }}
        keyFile: /certs/{{ TLS_KEY_FILE | domaintld.key }}