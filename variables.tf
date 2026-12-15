variable "cloudflare_api_token" {
  type        = string
  description = "Cloudflare の API Token"
  sensitive   = true
}

variable "cloudflare_account_id" {
  type        = string
  description = "Cloudflare の Account ID"
}

variable "newrelic_account_id" {
  type        = number
  description = "New Relic の Account ID"
}

variable "newrelic_api_key" {
  type        = string
  description = "New Relic の API Key"
  sensitive   = true
}

variable "newrelic_region" {
  type        = string
  description = "New Relic の Region"
}

variable "admin_gmail_address" {
  type        = string
  description = "管理者の Gmail アドレス"
  sensitive   = true
}

variable "admin_gws_address" {
  type        = string
  description = "管理者の GWS のアドレス"
  sensitive   = true
}

variable "cf_slack_general_webhook_url" {
  type        = string
  description = "Cloudflare の全般的な Slack 通知の Webhook URL"
  sensitive   = true
}

variable "cf_slack_general_webhook_secret" {
  type        = string
  description = "Cloudflare の全般的な Slack 通知の Webhook Secret"
  sensitive   = true
}

variable "cf_slack_tunnel_webhook_url" {
  type        = string
  description = "Cloudflare Tunnel 関連の Slack 通知の Webhook URL"
  sensitive   = true
}

variable "cf_slack_tunnel_webhook_secret" {
  type        = string
  description = "Cloudflare Tunnel 関連の Slack 通知の Webhook Secret"
  sensitive   = true
}

variable "cf_slack_status_webhook_url" {
  type        = string
  description = "Cloudflare のステータス関連の Slack 通知の Webhook URL"
  sensitive   = true
}

variable "cf_slack_status_webhook_secret" {
  type        = string
  description = "Cloudflare のステータス関連の Slack 通知の Webhook Secret"
  sensitive   = true
}
