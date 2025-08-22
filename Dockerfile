# 使用 NVIDIA 官方的 CUDA 基礎映像
FROM nvcr.io/nvidia/cuda:12.1.0-cudnn8-devel-ubuntu22.04

# 設置工作目錄
WORKDIR /app

# 安裝系統依賴
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    python3.10 \
    python3.10-dev \
    python3-pip \
    build-essential \
    git \
    cmake \
    libgl1-mesa-glx \
    libglib2.0-0 \
    ffmpeg \
    libsndfile1 \
    wget && \
    rm -rf /var/lib/apt/lists/*

# 創建符號連結
RUN rm -f /usr/bin/python /usr/bin/pip && \
    ln -s /usr/bin/python3 /usr/bin/python && \
    ln -s /usr/bin/pip3 /usr/bin/pip

# 升級 pip
RUN pip install --no-cache-dir --upgrade pip

# 步驟 1: 安裝所有基礎庫
RUN pip install --no-cache-dir \
    Flask \
    Werkzeug \
    numpy \
    Pillow \
    scipy \
    tqdm \
    imageio \
    opencv-python \
    trimesh \
    rembg \
    xatlas \
    einops \
    huggingface_hub \
    omegaconf \
    moderngl \
    transformers

# 步驟 2: 安裝 PyTorch
RUN pip install --no-cache-dir torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu121

# 步驟 3: 安裝 onnxruntime-gpu
RUN pip install --no-cache-dir onnxruntime-gpu

# 步驟 4: 從 GitHub 直接安裝 torchmcubes
RUN pip install --no-cache-dir git+https://github.com/tatsy/torchmcubes.git

# 複製應用程式代碼
COPY . .

# 暴露 Flask 應用程式的端口
EXPOSE 5000

# 定義容器啟動時執行的命令
CMD ["python", "app.py"]
