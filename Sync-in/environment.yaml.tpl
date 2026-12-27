server:
  publicUrl: {{ SYNCIN_URL | https://fichiers.domain.tld }}
mysql:
  url: 'mysql://root:{{ MARIADB_ROOT_PASSWORD }}@mariadb:3306/sync_in'
auth:
  provider: mysql
  encryptionKey: {{ ENCRYPTION_KEY }}
  token:
    access:
      secret: {{ ACCESS_SECRET }}
    refresh:
      secret: {{ REFRESH_SECRET }}
applications:
  files:
    dataPath: /app/data
    contentIndexing:
      ocr:
        languages: [fra, eng]
    editors:
      collabora:
        enabled: true
