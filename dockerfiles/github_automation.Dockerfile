FROM python:3.13-slim-trixie@sha256:608ead88b4be5e5f73e861b3fc7cc07076c9565a907051140a252e4d7be36534

COPY build_tools/github_automation_requirements.txt /tmp/requirements.txt
RUN python -m pip install --no-cache-dir --disable-pip-version-check \
    --only-binary=:all: --require-hashes -r /tmp/requirements.txt

# The PR greeter runs with write access, so ship the reviewed script in the image.
ADD --checksum=sha256:0e6ad16f7134eaf61500ce9e75194a4eb2f8efee1786dc31eaf0e82f93d17d54 \
    --chmod=755 \
    https://raw.githubusercontent.com/iree-org/iree/09f52e725114402c5f40fdb0bcc28ae479f0f2fb/build_tools/github_actions/github_automation.py \
    /usr/local/bin/github-automation.py
