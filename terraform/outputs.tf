output "dashboard_urls" {
  description = "서버별 대시보드 주소"
  value       = { for k, d in grafana_dashboard.service_overview : k => d.url }
}
