#!/usr/bin/env bash
set -e

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT_DIR"

# 构建（跳过测试以加快速度）
echo "Building project..."
mvn -T 1C clean package -DskipTests

mkdir -p logs

echo "Starting eureka-server (8761)..."
nohup mvn -pl eureka-server -am spring-boot:run > logs/eureka.log 2>&1 &
sleep 2

echo "Starting config-server (8888)..."
nohup mvn -pl config-server -am spring-boot:run > logs/config.log 2>&1 &
sleep 2

echo "Starting service-provider (8081)..."
nohup mvn -pl service-provider -am spring-boot:run > logs/provider.log 2>&1 &
sleep 2

echo "Starting service-consumer (8082)..."
nohup mvn -pl service-consumer -am spring-boot:run > logs/consumer.log 2>&1 &
sleep 2

echo "Starting gateway (8080)..."
nohup mvn -pl gateway -am spring-boot:run > logs/gateway.log 2>&1 &

echo "All services started. Check logs/ for output files (eureka.log, config.log, provider.log, consumer.log, gateway.log)."
