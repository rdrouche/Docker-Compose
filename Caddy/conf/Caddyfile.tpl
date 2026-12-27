{
	email {{ CADDY_EMAIL | admin@domain.tld }}
	# Pour vos essais, sans limite de demandes :
	#acme_ca https://acme-staging-v02.api.letsencrypt.org/directory
}

{{ CADDY_DOMAIN | www.domain.tld }} {
	root * /srv
	file_server
}

# Une application du réseau « web » :
#app.domain.tld {
#	reverse_proxy app:80
#}
