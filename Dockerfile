# 1. 基础镜像：使用最适合 Go 1.24 技术栈的轻量级官方 Alpine 镜像
FROM golang:1.24-alpine

# 2. 工作目录：全局设定为 /app
WORKDIR /app

# 3. 代码拷贝：将当前目录下的所有文件（包含测试环境依赖的 Git 历史）拷贝到容器的 /app 目录下
COPY . .

# 4. 依赖安装与编译：下载依赖并构建 Go 二进制可执行文件
RUN go mod download && CGO_ENABLED=0 GOOS=linux go build -o core_server core_server.go

# 6. 网络与端口：暴露该 API 默认运行的 2112 端口
EXPOSE 2112

# 7. 启动命令：确保容器一启动就能跑起核心服务
CMD ["./core_server"]
