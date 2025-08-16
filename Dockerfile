FROM python:3.10-slim

# real time logging
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNFUFFERED=1

WORKDIR /app

# Installing system dependancies
RUN apt-get update && apt-get install -y \
    build-essential \
    curl \
    && rm -rf /var/lib/apt/lists/*

COPY . .

RUN pip install --no-cache-dir -e .

# Used PORTS
# 8501 for backend. FASTAPI
# 9999 for frontend. streamlit automatically uses 8501 port.
EXPOSE 8501 
EXPOSE 9999

CMD ["python3", "app/main.py"]