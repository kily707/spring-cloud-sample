# spring-cloud-sample

这是一个用于学习和演示的最小 Spring Cloud 多模块示例仓库，包含以下模块：

- eureka-server：Eureka 服务注册中心（端口 8761）
- config-server：Spring Cloud Config（native，本地 config-repo）（端口 8888）
- service-provider：被注册的微服务，暴露 /hello（端口 8081）
- service-consumer：使用 OpenFeign 调用 service-provider 的示例（端口 8082）
- gateway：Spring Cloud Gateway 做简单路由到 provider（端口 8080）

本仓库默认使用 Java 17 + Spring Boot 3.1.3 + Spring Cloud 2022.0.3（已在顶层 pom.xml 中配置）。

## 先决条件

- Java 17+ JDK
- Maven 3.6+
- Git
- 端口：8761, 8888, 8081, 8082, 8080 可用

## 快速运行（推荐）

1. 克隆仓库：

   git clone https://github.com/kily707/spring-cloud-sample.git
   cd spring-cloud-sample

2. 单模块启动（推荐按顺序）：

   mvn -pl eureka-server -am spring-boot:run
   mvn -pl config-server -am spring-boot:run
   mvn -pl service-provider -am spring-boot:run
   mvn -pl service-consumer -am spring-boot:run
   mvn -pl gateway -am spring-boot:run

3. 验证：

- Eureka UI: http://localhost:8761
- Provider: http://localhost:8081/hello
- Consumer: http://localhost:8082/call
- Gateway: http://localhost:8080/provider/hello

## 一键启动脚本（Linux / macOS）

仓库提供了 scripts/start-all.sh，可以一次性构建并在后台启动所有模块（把日志写入 logs/）。用法：

  chmod +x scripts/start-all.sh
  ./scripts/start-all.sh

脚本会先运行 `mvn -T 1C clean package -DskipTests` 打包，然后以 `mvn -pl ... spring-boot:run` 的方式把模块放到后台运行（日志写到 logs/ 目录）。

> 注意：脚本使用了 `nohup` 和后台运行方式，便于快速启动学习环境。若在开发中需要调试，请优先用单模块启动方式在各自终端观察控制台输出。

## 停止脚本（Linux / macOS）

仓库提供了 scripts/stop-all.sh 用于尝试停止通过脚本或 mvn 启动的进程：

  chmod +x scripts/stop-all.sh
  ./scripts/stop-all.sh

该脚本会尝试使用 `pkill` 停止与 Spring Boot 相关的进程，请根据实际情况选择更安全的停止方式（例如在各自终端 Ctrl+C 或查找 pid 并 kill）。

## 构建并运行可执行 jar

如果你更喜欢运行 jar 文件：

  mvn -T 1C -pl eureka-server,config-server,service-provider,service-consumer,gateway -am clean package -DskipTests

然后到对应模块的 target 目录运行：

  java -jar eureka-server/target/eureka-server-0.0.1-SNAPSHOT.jar

## 常见问题

- 如果某个端口被占用，请先修改对应模块的 application.yml 中 `server.port` 或停止占用进程。
- 如果需要 Config Server 从 Git 仓库加载配置，请修改 config-server 的 application.yml 中 `spring.cloud.config.server.native.search-locations` 为 `git:` 地址并添加凭证（如需要）。

## 下一步建议

- 我可以：
  - 把 README 翻译成英文并丰富成详细文档；
  - 添加 Dockerfile 与 docker-compose 来容器化运行；
  - 添加 GitHub Actions 自动构建与测试；
  - 添加 Windows 下的启动脚本（.bat / PowerShell）。

如果你希望我继续做其中任何一项，请告诉我。
