FROM python:3.12-slim

RUN apt-get update \
 && apt-get install -y --no-install-recommends curl unzip ca-certificates nodejs default-jre-headless lua5.4 \
 && rm -rf /var/lib/apt/lists/*

# Lune for Linux (replaces the bundled Windows lune.exe)
RUN curl -fsSL -o /tmp/lune.zip https://github.com/lune-org/lune/releases/download/v0.11.2/lune-0.11.2-linux-x86_64.zip \
 && unzip /tmp/lune.zip -d /usr/local/bin && chmod +x /usr/local/bin/lune && rm /tmp/lune.zip

# Lute for Linux (main.luau/hookOp run `lute`; this nightly matches the parser API hookOp uses)
RUN curl -fsSL -o /tmp/lute.zip https://github.com/luau-lang/lute/releases/download/0.1.0-nightly.20260310/lute-linux-x86_64.zip \
 && python3 -c "import zipfile; zipfile.ZipFile('/tmp/lute.zip').extractall('/usr/local/bin')" \
 && chmod +x /usr/local/bin/lute && rm /tmp/lute.zip

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .

# Windows binaries don't run on Linux; the bot falls back to `lune` on PATH when lune.exe is missing
RUN find . -name "*.exe" -delete && rm -f lua51.dll

CMD ["python", "bot.py"]
