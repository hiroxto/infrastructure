locals {
  tunnel_eq12_01_cname = "${cloudflare_zero_trust_tunnel_cloudflared.eq12_01.id}.cfargotunnel.com"
}

#
# eq12-01
#
resource "cloudflare_zero_trust_tunnel_cloudflared" "eq12_01" {
  account_id    = var.cloudflare_account_id
  name          = "eq12_01"
  tunnel_secret = base64encode(random_password.eq12_01_tunnel_secret.result)
  config_src    = "cloudflare"
}

resource "random_password" "eq12_01_tunnel_secret" {
  length = 64

  # versionを変更するとシークレットが再生成される
  keepers = {
    version = "2"
  }
}

resource "cloudflare_zero_trust_tunnel_cloudflared_config" "eq12_01" {
  account_id = var.cloudflare_account_id
  tunnel_id  = cloudflare_zero_trust_tunnel_cloudflared.eq12_01.id
  source     = "cloudflare"

  config = {
    ingress = [
      {
        hostname = cloudflare_zero_trust_access_application.epgstation.domain
        service  = "http://127.0.0.1:8080"
        origin_request = {
          connect_timeout = 60
          tls_timeout     = 60
          tcp_keep_alive  = 60
        }
      },
      {
        hostname = cloudflare_zero_trust_access_application.fr24_feeder_status.domain
        service  = "http://127.0.0.1:8080"
        origin_request = {
          connect_timeout = 60
          tls_timeout     = 60
          tcp_keep_alive  = 60
        }
      },
      {
        hostname = cloudflare_zero_trust_access_application.piaware.domain
        service  = "http://127.0.0.1:8080"
        origin_request = {
          connect_timeout = 60
          tls_timeout     = 60
          tcp_keep_alive  = 60
        }
      },
      {
        hostname = cloudflare_zero_trust_access_application.navidrome_media1.domain
        service  = "http://127.0.0.1:8080"
        origin_request = {
          connect_timeout = 60
          tls_timeout     = 60
          tcp_keep_alive  = 60
        }
      },
      {
        hostname = cloudflare_zero_trust_access_application.navidrome_music.domain
        service  = "http://127.0.0.1:8080"
        origin_request = {
          connect_timeout = 60
          tls_timeout     = 60
          tcp_keep_alive  = 60
        }
      },
      {
        hostname = cloudflare_zero_trust_access_application.eq12_01_ssh.domain
        service  = "ssh://127.0.0.1:9922"
      },
      {
        service = "http_status:404"
      }
    ]
  }
}
