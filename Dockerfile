# 使用Python 3.12官方镜像作为基础
FROM python:3.12-slim

# 设置工作目录
WORKDIR /app

# 安装uv包管理器
RUN pip install uv

# 复制项目文件
COPY . .

# 使用uv安装依赖
RUN uv pip install --system -e .

# 暴露端口（用于SSE/HTTP传输模式）
EXPOSE 8000

# 设置环境变量默认值
ENV SERVER_TRANSPORT=streamable_http
ENV PYTHONUNBUFFERED=1

# 健康检查
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
  CMD curl -f http://localhost:8000/health || exit 1

# 启动命令
CMD ["python", "src/alibabacloud_rds_openapi_mcp_server/server.py"]