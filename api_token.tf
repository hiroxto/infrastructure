resource "cloudflare_api_token" "workers_builds_notifications_production" {
  name = "workers-builds-notifications - production"

  policies = [{
    effect = "allow"
    permission_groups = [
      {
        id = "ad99c5ae555e45c4bef5bdf2678388ba" # Workers CI Read（コンソール上の表示は「Workers Builds Configuration: Read」）
      },
      {
        id = "1a71c399035b4950a1bd1466bbe4f420" # Workers Scripts Read（コンソール上の表示は「Workers Scripts: Read」）
      },
    ]
    resources = jsonencode({
      "com.cloudflare.api.account.${var.cloudflare_account_id}" = "*"
    })
  }]
}

resource "cloudflare_api_token" "workers_builds_notifications_preview" {
  name = "workers-builds-notifications - preview"

  policies = [{
    effect = "allow"
    permission_groups = [
      {
        id = "ad99c5ae555e45c4bef5bdf2678388ba" # Workers CI Read（コンソール上の表示は「Workers Builds Configuration: Read」）
      },
      {
        id = "1a71c399035b4950a1bd1466bbe4f420" # Workers Scripts Read（コンソール上の表示は「Workers Scripts: Read」）
      },
    ]
    resources = jsonencode({
      "com.cloudflare.api.account.${var.cloudflare_account_id}" = "*"
    })
  }]
}
