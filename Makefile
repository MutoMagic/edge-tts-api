UV_RUN := uv run --locked

.PHONY: test lint typecheck format format-check check run

test:
	$(UV_RUN) python -m pytest

lint:
	$(UV_RUN) ruff check .

typecheck:
	$(UV_RUN) mypy --check-untyped-defs .

format:
	$(UV_RUN) ruff format .

format-check:
	$(UV_RUN) ruff format --check .

check: format-check lint typecheck test

run:
	$(UV_RUN) python app.py
