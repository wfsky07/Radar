.PHONY: up down test lint fmt eval-smoke eval-full demo-up demo-down

up:
	docker compose up -d

down:
	docker compose down

test:
	uv sync --all-packages
	uv run pytest

lint:
	uv run ruff check .
	uv run ruff format --check .

fmt:
	uv run ruff format .
	uv run ruff check --fix .

eval-smoke:
	@echo "not implemented until Phase 1"

eval-full:
	@echo "not implemented until Phase 1"

demo-up:
	@echo "not implemented until Step 1.8"

demo-down:
	@echo "not implemented until Step 1.8"
