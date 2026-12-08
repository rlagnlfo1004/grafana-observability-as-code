provider "grafana" {
  url  = var.grafana_url
  auth = var.grafana_auth
}

resource "grafana_folder" "services" {
  title = "Services (managed by Terraform)"
}

resource "grafana_dashboard" "service_overview" {
  for_each = var.services

  folder = grafana_folder.services.uid
  config_json = templatefile("${path.module}/../dashboards/service-overview.json.tftpl", {
    title          = "${each.key} (${each.value.environment})"
    uid            = substr("svc-${each.key}-${each.value.environment}", 0, 40)
    job            = each.value.job
    datasource_uid = var.prometheus_datasource_uid
  })
}
