FROM python:3.10-slim

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /image_app


RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc g++ curl \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*


RUN pip install --no-cache-dir torch==2.2.0+cpu torchvision==0.17.0+cpu -f https://download.pytorch.org/whl/torch_stable.html


COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt


COPY main.py .
COPY "model (2).pth" .

EXPOSE 8000


CMD ["uvicorn", "main:cifar_app", "--host", "0.0.0.0", "--port", "8000", "--workers", "2"]