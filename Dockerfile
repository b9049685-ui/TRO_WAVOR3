# TRO env logger: a Windows program, cross-compiled here and run with wine (same behaviour as on Windows)
FROM debian:trixie-slim AS tro
RUN apt-get update \
 && apt-get install -y --no-install-recommends git ca-certificates cmake ninja-build g++-mingw-w64-x86-64-posix wine wine64
COPY tro/build.sh /tmp/build.sh
RUN sh /tmp/build.sh /out

# .tro_test env logger: built natively for Linux
FROM debian:trixie-slim AS trotest
RUN apt-get update \
 && apt-get install -y --no-install-recommends git ca-certificates cmake ninja-build g++
COPY tro_test/build.sh tro_test/engine.patch /tmp/tro_test/
RUN sh /tmp/tro_test/build.sh /out

FROM python:3.12-slim

RUN apt-get update \
 && apt-get install -y --no-install-recommends curl unzip ca-certificates nodejs default-jre-headless lua5.4 luajit wine wine64 \
 && rm -rf /var/lib/apt/lists/*

# Lune for Linux (replaces the bundled Windows lune.exe)
RUN curl -fsSL -o /tmp/lune.zip https://github.com/lune-org/lune/releases/download/v0.11.2/lune-0.11.2-linux-x86_64.zip \
 && unzip /tmp/lune.zip -d /usr/local/bin && chmod +x /usr/local/bin/lune && rm /tmp/lune.zip

# Lute for Linux (main.luau/hookOp run `lute`; this nightly matches the parser API hookOp uses)
RUN curl -fsSL -o /tmp/lute.zip https://github.com/luau-lang/lute/releases/download/0.1.0-nightly.20260310/lute-linux-x86_64.zip \
 && python3 -c "import zipfile; zipfile.ZipFile('/tmp/lute.zip').extractall('/usr/local/bin')" \
 && chmod +x /usr/local/bin/lute && rm /tmp/lute.zip

# Luau CLI (MoonVeil tools) and darklua (.beautify/.minify/.darklua)
RUN curl -fsSL -o /tmp/luau.zip https://github.com/luau-lang/luau/releases/download/0.751/luau-ubuntu.zip \
 && python3 -c "import zipfile; zipfile.ZipFile('/tmp/luau.zip').extractall('/usr/local/bin')" \
 && chmod +x /usr/local/bin/luau* && rm /tmp/luau.zip
RUN curl -fsSL -o /tmp/darklua.zip https://github.com/seaofvoices/darklua/releases/download/v0.19.0/darklua-linux-x86_64.zip \
 && python3 -c "import zipfile; zipfile.ZipFile('/tmp/darklua.zip').extractall('/usr/local/bin')" \
 && chmod +x /usr/local/bin/darklua && rm /tmp/darklua.zip

# wine prefix for .tro, created at build time so the first command is not slow
ENV WINEPREFIX=/opt/wine WINEDEBUG=-all
RUN wine wineboot -i && wineserver -w
COPY --from=tro /out/tro.exe /opt/tro/tro.exe
COPY --from=trotest /out/tro_test /opt/tro/tro_test

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .

# Windows binaries don't run on Linux; the bot falls back to `lune` on PATH when lune.exe is missing
RUN find . -name "*.exe" -delete && rm -f lua51.dll

CMD ["python", "bot.py"]
