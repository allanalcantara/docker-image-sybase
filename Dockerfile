FROM ubuntu:16.04

LABEL maintainer="allanalc" \
      description="SAP Sybase SQL Anywhere 16"

COPY ./sqlanywhere16 /opt/sqlanywhere16

# Windows git flattens Linux symlinks into text files containing the target name.
# This recreates the proper symlinks for all .so stubs in lib64.
RUN find /opt/sqlanywhere16/lib64 -maxdepth 1 -type f -size -200c -name "*.so*" | while read f; do \
        target=$(cat "$f"); \
        real="/opt/sqlanywhere16/lib64/$target"; \
        if [ -f "$real" ]; then ln -sf "$target" "$f"; fi; \
    done

ENV LD_LIBRARY_PATH="/opt/sqlanywhere16/lib64"
ENV PATH="/opt/sqlanywhere16/bin64:${PATH}"

EXPOSE 2638

CMD ["dbsrv16", "-x", "tcpip(PORT=2638)", "/opt/sqlanywhere16/demo.db"]
