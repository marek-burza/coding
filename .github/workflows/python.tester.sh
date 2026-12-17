#!/usr/bin/env sh

set -e

unset VIRTUAL_ENV
uv venv --allow-existing
uv pip install -r .github/workflows/requirements.txt
find algorithm-design -mindepth 1 \( -name '.*' -o -exec test -e {}/Dockerfile \; \) -prune -o -type d -exec touch {}/__init__.py \;
uv run --no-project coverage run -m pytest algorithm-design -o python_files="*.py" -p no:cacheprovider --ignore=algorithm-design/other/banking --ignore=algorithm-design/other/mac
uv run --no-project coverage report --show-missing --omit="*/__init__.py" -i
uv run --no-project coverage xml -i
(find . -name __pycache__ -exec rm -rf {} \; 2>/dev/null) || true
find algorithm-design -name ".*" -prune -o -name __init__.py -exec git check-ignore -q {} \; -exec rm {} \;
