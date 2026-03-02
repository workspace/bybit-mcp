FROM python:3.12-slim

WORKDIR /app

# Install uv for fast dependency management
COPY --from=ghcr.io/astral-sh/uv:latest /uv /usr/local/bin/uv

# Copy project files
COPY pyproject.toml uv.lock ./
COPY src/ src/

# Install dependencies (production only)
RUN uv sync --no-dev --frozen

# Default: remote HTTP transport
ENV BYBIT_MCP_TRANSPORT=streamable-http
ENV BYBIT_MCP_HOST=0.0.0.0
ENV BYBIT_MCP_PORT=8000
ENV BYBIT_TESTNET=true
ENV BYBIT_MODE=read

EXPOSE 8000

CMD ["uv", "run", "bybit-mcp-server"]
