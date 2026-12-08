resource "grafana_contact_point" "slack_critical" {
  count = var.slack_webhook_critical == "" ? 0 : 1
  name  = "slack-critical"

  slack {
    url = var.slack_webhook_critical
  }
}

resource "grafana_contact_point" "slack_warning" {
  count = var.slack_webhook_warning == "" ? 0 : 1
  name  = "slack-warning"

  slack {
    url = var.slack_webhook_warning
  }
}

# 서버마다 5xx 비율 알림을 만든다. 규칙 본문은 alerting/ 아래 템플릿에서 관리한다.
resource "grafana_rule_group" "http_errors" {
  for_each = var.services

  name             = "${each.key}-${each.value.environment}-http"
  folder_uid       = grafana_folder.services.uid
  interval_seconds = 60

  rule {
    name      = "5xx 비율 증가"
    condition = "C"
    for       = "5m"

    labels = {
      severity    = "critical"
      service     = each.key
      environment = each.value.environment
    }

    annotations = {
      summary = "${each.key} 5xx 비율이 5분 동안 기준을 넘었습니다"
    }

    data {
      ref_id         = "A"
      datasource_uid = var.prometheus_datasource_uid
      relative_time_range {
        from = 600
        to   = 0
      }
      model = jsonencode({
        refId = "A"
        expr  = "sum(rate(http_server_requests_seconds_count{job=\"${each.value.job}\",status=~\"5..\"}[5m])) / clamp_min(sum(rate(http_server_requests_seconds_count{job=\"${each.value.job}\"}[5m])), 1e-9)"
      })
    }

    data {
      ref_id         = "C"
      datasource_uid = "__expr__"
      relative_time_range {
        from = 0
        to   = 0
      }
      model = jsonencode({
        refId      = "C"
        type       = "threshold"
        expression = "A"
        conditions = [{ evaluator = { type = "gt", params = [0.05] } }]
      })
    }
  }
}
