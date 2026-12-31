FROM python:3.15-slim-trixie@sha256:0f67aa500f18586fe4e9bb124c4431661e28e5254fddab76027fc8b8fc751b8a
USER root
RUN set -eux; if ! getent group 1000 >/dev/null; then groupadd --gid 1000 hhf; fi; \
    if ! getent passwd 1000 >/dev/null; then useradd --uid 1000 --gid 1000 --no-create-home --home-dir /home/hhf --shell /usr/sbin/nologin hhf; fi; \
    install -d -o 1000 -g 1000 -m 0755 /home/hhf /work
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1 PIP_DISABLE_PIP_VERSION_CHECK=1 PIP_NO_CACHE_DIR=1
ENV HOME=/home/hhf
WORKDIR /work
USER 1000:1000
CMD ["python3"]
LABEL org.opencontainers.image.vendor="HHF Technology" org.opencontainers.image.title="HHF independent Rootless Python runtime"
