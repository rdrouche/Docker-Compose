{
  "databases": [
    {
      "name": "{{ DB_LABEL | Ma base }}",
      "type": "{{ DB_TYPE | postgresql }}",
      "host": "{{ DB_HOST }}",
      "port": {{ DB_PORT | 5432 }},
      "database": "{{ DB_NAME }}",
      "username": "{{ DB_USER }}",
      "password": "{{ DB_PASSWORD }}",
      "generated_id": "{{ DB_ID }}"
    }
  ]
}
