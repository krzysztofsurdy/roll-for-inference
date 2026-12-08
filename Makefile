.PHONY: check test fix setup

check: test
	uv run ruff check .
	uv run ruff format --check
	uv run pyright

test:
	uv run pytest -q

fix:
	uv run ruff check --fix
	uv run ruff format

setup:
	uv sync
	uv run pre-commit install
