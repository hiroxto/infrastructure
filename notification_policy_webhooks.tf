# Cloudflare APIはurlの一部を伏せて返すため、毎回差分が出ないようにurlをignore_changesに含める。urlの変数を変更しても反映されないため、変更時はignore_changesから外す
resource "cloudflare_notification_policy_webhooks" "slack" {
  account_id = var.cloudflare_account_id
  name       = "Cloudflare Notification"
  url        = var.cf_slack_general_webhook_url
  secret     = var.cf_slack_general_webhook_secret

  lifecycle {
    ignore_changes = [
      secret,
      url,
    ]
  }
}

resource "cloudflare_notification_policy_webhooks" "slack_tunnel" {
  account_id = var.cloudflare_account_id
  name       = "Cloudflare Tunnel event"
  url        = var.cf_slack_tunnel_webhook_url
  secret     = var.cf_slack_tunnel_webhook_secret

  lifecycle {
    ignore_changes = [
      secret,
      url,
    ]
  }
}

resource "cloudflare_notification_policy_webhooks" "slack_status" {
  account_id = var.cloudflare_account_id
  name       = "Cloudflare Status"
  url        = var.cf_slack_status_webhook_url
  secret     = var.cf_slack_status_webhook_secret

  lifecycle {
    ignore_changes = [
      secret,
      url,
    ]
  }
}
