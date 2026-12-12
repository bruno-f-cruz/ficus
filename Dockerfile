FROM python:3.12-slim

# Install uv (pinned, so a build is reproducible).
COPY --from=ghcr.io/astral-sh/uv:0.13.15 /uv /uvx /bin/

ENV UV_COMPILE_BYTECODE=1 UV_LINK_MODE=copy
WORKDIR /app

# Dependencies first, in their own layer: a code change doesn't reinstall them.
# The repo is a uv workspace; `--package ficus` installs only the server's
# dependencies (the client is never installed in the image).
COPY pyproject.toml uv.lock ./
RUN uv sync --frozen --no-dev --package ficus --no-install-workspace --no-cache

# Then the application. The package version normally comes from the git tag,
# but .git is not in the build context: release builds pass it in instead
# (the publish-container job in ficus-cicd.yml); other builds fall back to 0.0.0.
COPY . /app
ARG FICUS_VERSION=0.0.0
RUN SETUPTOOLS_SCM_PRETEND_VERSION=${FICUS_VERSION} uv sync --frozen --no-dev --package ficus --no-cache

# Place executables in the environment
ENV PATH="/app/.venv/bin:$PATH"

# Settings come from the environment at run time: see .env.example.
CMD ["fastapi", "run", "/app/packages/ficus/src/ficus/main.py", "--port", "8000", "--host", "0.0.0.0"]
