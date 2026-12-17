#!/usr/bin/env sh

set -e

unset VIRTUAL_ENV
uv venv --allow-existing
uv pip install -r .github/workflows/requirements.txt
find algorithm-design -mindepth 1 \( -name '.*' -o -exec test -e {}/Dockerfile \; \) -prune -o -type d -exec touch {}/__init__.py \;
echo "--- ruff ---"
uv run --no-project ruff check --config .github/linters/.ruff.toml algorithm-design
uv run --no-project ruff format --check --diff --config .github/linters/.ruff.toml algorithm-design
echo "--- ty ---"
uv run --no-project ty check algorithm-design
echo "--- mypy ---"
uv run --no-project mypy algorithm-design --exclude banking --exclude mac
echo "--- bandit ---"
uv run --no-project bandit --skip B101 -r algorithm-design -x '*/.venv/*'
echo "--- complexipy ---"
uv run --no-project complexipy algorithm-design --max-complexity-allowed 25
find algorithm-design -name ".*" -prune -o -name __init__.py -exec git check-ignore -q {} \; -exec rm {} \;
