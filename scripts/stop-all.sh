#!/usr/bin/env bash
set -e

echo "Stopping spring-boot related processes (might require sudo)..."

# 尝试结束通过 `mvn spring-boot:run` 启动的进程
pkill -f "mvn.*spring-boot:run" || true
# 尝试结束直接运行的 java spring-boot 进程
pkill -f "org.springframework.boot.loader.JarLauncher" || true
pkill -f "spring-boot" || true

echo "Stop command issued. If some processes remain, check with: ps aux | grep java"
