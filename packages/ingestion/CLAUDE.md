# radar-ingestion
커넥터, 스크래퍼, Airflow DAGs — 소스별 원문 데이터 수집.

## 규약
- 모든 커넥터는 SourceConnector 인터페이스(fetch → list[RawDocument]) 구현.
- 지역·소스는 config로 추가, 코드 분기 금지.
- 테스트는 vcrpy 카세트.
