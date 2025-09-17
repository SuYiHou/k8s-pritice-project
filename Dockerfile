
# --- Stage 1: Build ---
# 使用包含 Maven 的 JDK 镜像来构建应用
FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /app
# 复制项目文件
COPY pom.xml .
COPY src ./src
# 打包 Spring Boot 应用
RUN mvn clean package -DskipTests

# --- Stage 2: Run ---
# 使用一个更小的 JRE 镜像来运行应用
FROM eclipse-temurin:21-jre-alpine
WORKDIR /app
# 从构建阶段复制打包好的 jar 文件
COPY --from=build /app/target/*.jar app.jar
# 暴露端口（根据你的应用配置）
EXPOSE 8080
# 运行应用
ENTRYPOINT ["java", "-jar", "app.jar"]