resource "cloudflare_zero_trust_access_service_token" "navidrome_music" {
  account_id = var.cloudflare_account_id
  name       = "Navidrome Music"
  duration   = "forever"

  # client_secret_versionを増やすとシークレットが再発行され、古いシークレットはprevious_client_secret_expires_atに失効する
  client_secret_version             = 2
  previous_client_secret_expires_at = "2026-12-16T15:00:00Z"
}
