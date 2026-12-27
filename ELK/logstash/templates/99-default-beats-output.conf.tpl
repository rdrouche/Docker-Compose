output {
  if [@metadata][pipeline] {
    elasticsearch {
      hosts => ["{{ ELASTIC_HOST }}:9200"]
      manage_template => false
      ssl => true
      ssl_certificate_verification => false
      index => "%{[@metadata][beat]}-%{[@metadata][version]}-%{+YYYY.MM.dd}"
      pipeline => "%{[@metadata][pipeline]}"
      user => "elastic"
		  password => "{{ ELASTIC_PWD }}"
    }
  } else {
    elasticsearch {
      hosts => ["{{ ELASTIC_HOST }}:9200"]
      ssl => true
      ssl_certificate_verification => false
      manage_template => false
      index => "%{[@metadata][beat]}-%{[@metadata][version]}-%{+YYYY.MM.dd}"
      user => "elastic"
		  password => "{{ ELASTIC_PWD }}"
    }
  }
}
