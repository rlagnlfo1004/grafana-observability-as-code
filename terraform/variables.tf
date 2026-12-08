variable "grafana_url" {
  description = "Grafana 주소"
  type        = string
}

variable "grafana_auth" {
  description = "Grafana 서비스 계정 토큰"
  type        = string
  sensitive   = true
}

variable "prometheus_datasource_uid" {
  description = "지표 조회에 쓸 Prometheus 데이터소스 UID"
  type        = string
}

variable "services" {
  description = "관측 대상 서버 목록. 서버를 추가하면 같은 대시보드와 알림이 생긴다"
  type = map(object({
    job         = string
    environment = string
  }))
  default = {}
}

variable "slack_webhook_critical" {
  description = "critical 알림을 받을 Slack Webhook URL"
  type        = string
  sensitive   = true
  default     = ""
}

variable "slack_webhook_warning" {
  description = "warning 알림을 받을 Slack Webhook URL"
  type        = string
  sensitive   = true
  default     = ""
}
