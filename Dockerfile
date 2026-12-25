FROM python:3.12-slim
WORKDIR /app
LABEL org.opencontainers.image.source="https://github.com/stuardox/lab-id-agentbeats-benchmark"
RUN pip install --no-cache-dir "a2a-sdk==0.3.5" "httpx==0.28.1" "uvicorn==0.34.0" "fastapi==0.115.12" "sse-starlette>=1.6.5,<3" && pip freeze > /app/dependency-lock.txt
COPY candidate.zip SHA256SUMS.txt ./
RUN python -m zipfile -e candidate.zip /app && sha256sum -c SHA256SUMS.txt && python -m compileall -q /app && mkdir -p /workspace/purple_output
EXPOSE 9009
ENTRYPOINT ["python","-u","/app/run_a2a.py"]
