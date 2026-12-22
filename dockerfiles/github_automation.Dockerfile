FROM python:3.13-slim-trixie@sha256:608ead88b4be5e5f73e861b3fc7cc07076c9565a907051140a252e4d7be36534

COPY build_tools/github_automation_requirements.txt /tmp/requirements.txt
RUN python -m pip install --no-cache-dir --disable-pip-version-check \
    --only-binary=:all: --require-hashes -r /tmp/requirements.txt

COPY --chmod=755 build_tools/github_automation.py /usr/local/bin/github-automation.py
