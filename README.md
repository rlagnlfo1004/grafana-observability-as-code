# grafana-observability-as-code

Grafana 대시보드와 알림 규칙을 코드로 관리하는 저장소입니다.

## 왜 만드나

- 대시보드와 알림을 Grafana 화면에서 직접 고치면, 누가 언제 무엇을 바꿨는지 남지 않습니다.
- 서버를 추가할 때마다 대시보드와 알림을 손으로 다시 만들어야 합니다.
- 알림 규칙이 없으면 사람이 대시보드를 열어 봐야 장애를 알 수 있습니다.

## 구조

| 경로 | 내용 |
| --- | --- |
| `terraform/` | Grafana provider, 폴더, 대시보드, 알림 규칙, 알림 채널 |
| `dashboards/` | 서버별로 찍어 내는 대시보드 템플릿 |
| `alerting/` | 알림 기준 정리 |
| `.github/workflows/` | PR마다 `terraform fmt` · `validate` 실행 |

## 사용 방법

1. `terraform/terraform.tfvars.example` 을 `terraform.tfvars` 로 복사하고 서버 목록(`services`)을 채웁니다.
2. 비밀 값은 환경 변수로 넘깁니다: `TF_VAR_grafana_auth`, `TF_VAR_slack_webhook_critical`, `TF_VAR_slack_webhook_warning`.
3. `cd terraform && terraform init && terraform plan` 으로 바뀔 내용을 확인한 뒤 `terraform apply` 합니다.

서버를 하나 더 관측하려면 `services` 에 한 줄만 추가하면 됩니다. 같은 대시보드와 5xx 알림이 함께 생깁니다.

## 상태

초기 구성 단계입니다. 서버별 개요 대시보드(요청 수, 5xx 비율, p95, DB 커넥션 풀)와 5xx 비율 알림만 있습니다.

## 참고

- [Grafana: Provision alerting resources with Terraform](https://grafana.com/docs/grafana/latest/alerting/set-up/provision-alerting-resources/terraform-provisioning/)
- [Grafana 블로그: Grafana alerts as code with Terraform](https://grafana.com/blog/grafana-alerts-as-code-get-started-with-terraform-and-grafana-alerting/)
