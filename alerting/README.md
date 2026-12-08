# alerting

알림 규칙 기준을 정리하는 곳입니다. 실제 리소스는 `terraform/alerting.tf` 에서 만듭니다.

| 알림 | 기준 | 심각도 |
| --- | --- | --- |
| 5xx 비율 증가 | 5분 동안 5% 초과 | critical |
| p95 응답 시간 | 예정 | warning |
| DB 커넥션 풀 고갈 | 예정 | critical |
| JVM 힙 사용률 | 예정 | warning |
| 비즈니스 지표 급감 | 예정 (평소 같은 시간대 대비) | critical |
