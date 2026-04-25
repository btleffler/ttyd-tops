FROM alpine:latest

ARG TOOL_PACKAGES=""
ARG TOOL_TITLE="ttyd-tops — host monitor"
ARG TOOL_CMD="top"
ARG TOOL_VARIANT="top"

LABEL org.opencontainers.image.title="ttyd-tops" \
      org.opencontainers.image.description="Browser-based TUI host monitors (top/htop/btop/atop/bottom). One image, runtime-controlled privilege." \
      org.opencontainers.image.source="https://github.com/btleffler/ttyd-tops" \
      org.opencontainers.image.url="https://github.com/btleffler/ttyd-tops" \
      org.opencontainers.image.documentation="https://github.com/btleffler/ttyd-tops#readme" \
      org.opencontainers.image.authors="btleffler <btleffler@gmail.com>" \
      org.opencontainers.image.licenses="MIT"

LABEL org.opencontainers.image.variant="${TOOL_VARIANT}"

RUN apk add --no-cache ttyd ${TOOL_PACKAGES} && \
    adduser -D monitor

COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

ENV LANG=C.UTF-8
ENV TOOL_TITLE="${TOOL_TITLE}"
ENV TOOL_CMD="${TOOL_CMD}"

USER monitor

EXPOSE 7681

CMD ["/usr/local/bin/entrypoint.sh"]
