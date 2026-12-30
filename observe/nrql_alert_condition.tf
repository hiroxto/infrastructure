#
# Golden Signals
#
resource "newrelic_nrql_alert_condition" "high_application_error_percentage" {
  name      = "High Application Error percentage"
  policy_id = newrelic_alert_policy.golden_signals.id
  enabled   = true
  type      = "baseline"

  baseline_direction           = "UPPER_ONLY"
  violation_time_limit_seconds = 2592000

  nrql {
    query = "FROM Metric SELECT count(apm.service.error.count) / count(apm.service.transaction.duration) as 'Error Rate' WHERE appName LIKE '%' FACET entity.guid, appName"
  }

  critical {
    operator              = "above"
    threshold             = 3
    threshold_duration    = 300
    threshold_occurrences = "all"
  }
}

resource "newrelic_nrql_alert_condition" "high_application_response_time" {
  name      = "High Application Response Time"
  policy_id = newrelic_alert_policy.golden_signals.id
  enabled   = true
  type      = "baseline"

  baseline_direction           = "UPPER_ONLY"
  violation_time_limit_seconds = 2592000

  nrql {
    query = "SELECT average(newrelic.goldenmetrics.apm.application.responseTimeMs) FROM Metric FACET entity.guid, appName"
  }

  critical {
    operator              = "above"
    threshold             = 3
    threshold_duration    = 300
    threshold_occurrences = "all"
  }
}

resource "newrelic_nrql_alert_condition" "high_cpu" {
  name      = "High CPU"
  policy_id = newrelic_alert_policy.golden_signals.id
  enabled   = true
  type      = "static"

  violation_time_limit_seconds = 2592000

  nrql {
    query = "SELECT average(`host.cpuPercent`) FROM Metric FACET entity.guid, host.hostname"
  }

  critical {
    operator              = "above"
    threshold             = 85
    threshold_duration    = 300
    threshold_occurrences = "all"
  }
}

resource "newrelic_nrql_alert_condition" "low_application_throughput" {
  name      = "Low Application Throughput"
  policy_id = newrelic_alert_policy.golden_signals.id
  enabled   = true
  type      = "baseline"

  baseline_direction             = "LOWER_ONLY"
  expiration_duration            = 600
  violation_time_limit_seconds   = 2592000
  close_violations_on_expiration = true
  open_violation_on_expiration   = true

  nrql {
    query = "SELECT average(`newrelic.goldenmetrics.apm.application.throughput`) FROM Metric FACET entity.guid, appName"
  }

  critical {
    operator              = "above"
    threshold             = 3
    threshold_duration    = 300
    threshold_occurrences = "all"
  }
}

#
# Host Alerts
#
resource "newrelic_nrql_alert_condition" "host_not_reporting" {
  name      = "Host not reporting"
  policy_id = newrelic_alert_policy.host_alerts.id
  enabled   = true
  type      = "static"

  aggregation_window           = 60
  aggregation_method           = "event_flow"
  aggregation_delay            = 0
  expiration_duration          = 600
  violation_time_limit_seconds = 2592000

  close_violations_on_expiration = true
  open_violation_on_expiration   = true

  nrql {
    query = "SELECT latest(`host.uptime`) FROM Metric FACET entity.guid, host.hostname"
  }

  critical {
    operator              = "below"
    threshold             = 0
    threshold_duration    = 300
    threshold_occurrences = "all"
  }
}

resource "newrelic_nrql_alert_condition" "host_rebooted" {
  name        = "Host rebooted"
  description = "ホストの起動から10分以内のデータが検出された"
  policy_id   = newrelic_alert_policy.host_alerts.id
  enabled     = true
  type        = "static"

  aggregation_window           = 60
  aggregation_method           = "event_flow"
  aggregation_delay            = 120
  violation_time_limit_seconds = 2592000

  nrql {
    query = "SELECT latest(`host.uptime`) FROM Metric FACET entity.guid, host.hostname"
  }

  critical {
    operator              = "below"
    threshold             = 600
    threshold_duration    = 60
    threshold_occurrences = "at_least_once"
  }
}

resource "newrelic_nrql_alert_condition" "disk_unmounted" {
  for_each = toset([
    "/mnt/dtv",
    "/mnt/media1",
    "/mnt/music",
  ])

  name        = "Disk unmounted (${each.value})"
  description = "${each.value} のデータが5分間届いていない"
  policy_id   = newrelic_alert_policy.host_alerts.id
  enabled     = true
  type        = "static"

  aggregation_window           = 60
  aggregation_method           = "event_flow"
  aggregation_delay            = 120
  violation_time_limit_seconds = 2592000

  nrql {
    # mountPointをWHERE句で絞るとマウントが外れたときに0件ではなくデータなしになり、しきい値で判定されないため、filterで絞る
    query = "SELECT filter(count(*), WHERE mountPoint = '${each.value}') FROM StorageSample WHERE hostname = '${data.newrelic_entity.eq12_01.name}'"
  }

  critical {
    operator              = "below"
    threshold             = 1
    threshold_duration    = 300
    threshold_occurrences = "all"
  }
}

#
# System Alerts
#
resource "newrelic_nrql_alert_condition" "error_logs" {
  name                         = "Error logs"
  description                  = "WARN/ERROR/FATALのログが検出された"
  policy_id                    = newrelic_alert_policy.system_alerts.id
  enabled                      = true
  type                         = "static"
  aggregation_window           = 60
  aggregation_method           = "event_flow"
  aggregation_delay            = 0
  violation_time_limit_seconds = 300

  nrql {
    query = "SELECT count(*) FROM Log WHERE message RLIKE '.*\\\\[(WARN|ERROR|FATAL)\\\\].*' AND entity.guids = '${data.newrelic_entity.eq12_01.guid}'"
  }

  critical {
    operator              = "above"
    threshold             = 1
    threshold_duration    = 60
    threshold_occurrences = "all"
  }
}

resource "newrelic_nrql_alert_condition" "slightly_high_cpu" {
  name      = "Slightly High CPU"
  policy_id = newrelic_alert_policy.system_alerts.id
  enabled   = true
  type      = "static"

  violation_time_limit_seconds = 2592000

  nrql {
    query = "SELECT average(`host.cpuPercent`) FROM Metric FACET entity.guid, host.hostname"
  }

  critical {
    operator              = "above"
    threshold             = 20
    threshold_duration    = 3600
    threshold_occurrences = "all"
  }
}

resource "newrelic_nrql_alert_condition" "high_memory_usage" {
  name      = "High Memory Usage"
  policy_id = newrelic_alert_policy.system_alerts.id
  enabled   = true
  type      = "static"

  aggregation_window           = 300
  aggregation_method           = "event_flow"
  aggregation_delay            = 0
  violation_time_limit_seconds = 2592000

  nrql {
    query = "SELECT latest(`host.memoryUsedPercent`) FROM Metric FACET entity.guid, host.hostname"
  }

  warning {
    operator              = "above"
    threshold             = 80
    threshold_duration    = 300
    threshold_occurrences = "all"
  }

  critical {
    operator              = "above"
    threshold             = 90
    threshold_duration    = 300
    threshold_occurrences = "all"
  }
}

resource "newrelic_nrql_alert_condition" "storage_usage" {
  name               = "Disk Usage"
  policy_id          = newrelic_alert_policy.system_alerts.id
  enabled            = true
  type               = "static"
  aggregation_window = 300 # 5min
  aggregation_method = "event_flow"
  aggregation_delay  = 0

  nrql {
    query = "SELECT latest(`host.disk.usedPercent`) FROM Metric FACET `entity.name`"
  }

  warning {
    operator              = "above"
    threshold             = 60
    threshold_duration    = 300
    threshold_occurrences = "all"
  }

  critical {
    operator              = "above"
    threshold             = 75
    threshold_duration    = 300
    threshold_occurrences = "all"
  }
}

resource "newrelic_nrql_alert_condition" "low_disk_free_space" {
  name               = "Low Disk Free Space"
  policy_id          = newrelic_alert_policy.system_alerts.id
  enabled            = true
  type               = "static"
  aggregation_window = 300 # 5min
  aggregation_method = "event_flow"
  aggregation_delay  = 0

  nrql {
    query = "SELECT latest(diskFreePercent) FROM StorageSample WHERE filesystemType NOT IN ('tmpfs', 'devtmpfs', 'squashfs', 'overlay') FACET mountPoint"
  }

  warning {
    operator              = "below"
    threshold             = 20
    threshold_duration    = 300
    threshold_occurrences = "all"
  }

  critical {
    operator              = "below"
    threshold             = 10
    threshold_duration    = 300
    threshold_occurrences = "all"
  }
}

resource "newrelic_nrql_alert_condition" "high_disk_inode_usage" {
  name               = "High Disk Inode Usage"
  policy_id          = newrelic_alert_policy.system_alerts.id
  enabled            = true
  type               = "static"
  aggregation_window = 300 # 5min
  aggregation_method = "event_flow"
  aggregation_delay  = 0

  nrql {
    query = "SELECT latest(inodesUsedPercent) FROM StorageSample WHERE hostname = '${data.newrelic_entity.eq12_01.name}' AND filesystemType NOT IN ('tmpfs', 'devtmpfs', 'squashfs', 'overlay') FACET mountPoint"
  }

  warning {
    operator              = "above"
    threshold             = 70
    threshold_duration    = 300
    threshold_occurrences = "all"
  }

  critical {
    operator              = "above"
    threshold             = 85
    threshold_duration    = 300
    threshold_occurrences = "all"
  }
}

resource "newrelic_nrql_alert_condition" "disk_read_only" {
  name        = "Disk read-only"
  description = "ディスクが読み取り専用でマウントされている"
  policy_id   = newrelic_alert_policy.system_alerts.id
  enabled     = true
  type        = "static"

  aggregation_window           = 60
  aggregation_method           = "event_flow"
  aggregation_delay            = 120
  violation_time_limit_seconds = 2592000

  nrql {
    query = "SELECT filter(count(*), WHERE isReadOnly = 'true') FROM StorageSample WHERE hostname = '${data.newrelic_entity.eq12_01.name}' FACET mountPoint"
  }

  critical {
    operator              = "above"
    threshold             = 0
    threshold_duration    = 300
    threshold_occurrences = "all"
  }
}
