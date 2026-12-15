terraform {
  required_version = ">= 1.10.0"

  backend "s3" {
    bucket       = "hiroxto-infrastructure-terraform"
    key          = "terraform.tfstate"
    region       = "ap-northeast-1"
    encrypt      = true
    use_lockfile = true
  }

  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "5.29.0"
    }

    newrelic = {
      source  = "newrelic/newrelic"
      version = "3.101.12"
    }
  }
}
