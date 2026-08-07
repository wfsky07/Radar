# Radar
글로벌(US·EU·SG·KR) 스타트업 펀딩·채용 데이터를 수집해 AI로 매칭하는 플랫폼.
상세 아키텍처: docs/architecture.md (필요할 때만 읽기)

## Commands (추측 금지, 이것만 사용)
- make up / make down : 로컬 스택 기동/중지
- make test : 전체 테스트
- make lint : ruff check + format 검사
- make eval-smoke : 빠른 eval (~2분)
- make eval-full : 전체 eval — LLM 비용 발생, 반드시 사용자 승인 후 실행

## Rules
- 코드 수정 후 반드시 make test. eval 관련 수정 후 make eval-smoke.
- 새 라이브러리 도입 전 반드시 제안하고 승인을 기다린다.
- 아키텍처 결정이 발생하면 docs/adr/에 ADR 작성 (template.md 사용).
- infra/에서는 terraform plan까지만. apply/destroy는 절대 실행하지 않는다.
- .env, secrets, ~/.aws, 자격증명 파일에 접근하지 않는다.
- 외부 API 테스트는 vcrpy 카세트로만. 실 API를 호출하는 테스트를 작성하지 않는다.
- 과금성 명령(runpod, aws) 실행 금지 — 사람에게 요청한다.

## Git
- main 직접 커밋 금지. 작업 시작 시 {type}/{phase}-{작업} 브랜치 생성.
- Conventional Commits. 커밋은 논리 단위로 분리.
- git push --force, git rebase -i, git tag 실행 금지 (사람 전용).
- PR은 gh pr create로, 본문에 [변경 요약 / 테스트 결과 / eval 영향] 3항목.

## Map
packages/{ingestion,extraction,resolution,rag,agents,evals,api,mcp_server}
각 패키지에 로컬 CLAUDE.md가 있다. 작업 전 해당 패키지의 CLAUDE.md만 읽는다.
전체 트리 탐색으로 컨텍스트를 낭비하지 않는다.
