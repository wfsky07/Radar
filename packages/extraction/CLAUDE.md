# radar-extraction
LLM 구조화 추출 — 원문에서 FundingEvent 등 구조화 데이터 생성.

## 규약
- 출력은 FundingEvent Pydantic 스키마로 고정.
- 스키마 변경은 ADR 필수.
- 통화는 정규화 테이블 사용.
