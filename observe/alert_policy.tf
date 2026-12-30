resource "newrelic_alert_policy" "golden_signals" {
  name                = "Golden Signals"
  incident_preference = "PER_CONDITION_AND_TARGET"
}

resource "newrelic_alert_policy" "dtv_alerts" {
  name                = "DTV Alerts"
  incident_preference = "PER_CONDITION_AND_TARGET"
}

resource "newrelic_alert_policy" "system_alerts" {
  name                = "System Alerts"
  incident_preference = "PER_CONDITION_AND_TARGET"
}

resource "newrelic_alert_policy" "host_alerts" {
  name                = "Host Alerts"
  incident_preference = "PER_CONDITION_AND_TARGET"
}
