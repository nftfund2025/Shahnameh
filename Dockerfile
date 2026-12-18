# Render: create a Web Service from this folder (Docker). Render sets PORT; the relay listens on it.
FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends wget unzip ca-certificates \
    && rm -rf /var/lib/apt/lists/*
RUN wget -q https://github.com/godotengine/godot/releases/download/4.7-stable/Godot_v4.7-stable_linux.x86_64.zip \
    && unzip -q Godot_v4.7-stable_linux.x86_64.zip \
    && mv Godot_v4.7-stable_linux.x86_64 /usr/local/bin/godot \
    && chmod +x /usr/local/bin/godot \
    && rm Godot_v4.7-stable_linux.x86_64.zip
WORKDIR /app
COPY . /app
CMD ["godot", "--headless", "--path", "/app", "-s", "relay_server.gd"]
