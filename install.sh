#!/bin/zsh
# =========================================================
# Auto setup Stable Diffusion WebUI (AUTOMATIC1111) + Kohya-SS
# Untuk Mac M1/M2/M3 (Apple Silicon, Metal/MPS)
# =========================================================

echo "🚀 Setup Stable Diffusion + LoRA Training di Mac bermula..."

# ---------------------------------------------------------
# 1. Install Homebrew jika belum ada
# ---------------------------------------------------------
if ! command -v brew &> /dev/null
then
    echo "📦 Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

# ---------------------------------------------------------
# 2. Install dependencies asas
# ---------------------------------------------------------
echo "📦 Installing system dependencies..."
brew install cmake protobuf rust python@3.10 git wget

# ---------------------------------------------------------
# 3. Setup Stable Diffusion WebUI (AUTOMATIC1111)
# ---------------------------------------------------------
echo "📂 Clone Stable Diffusion WebUI..."
if [ ! -d "stable-diffusion-webui" ]; then
    git clone https://github.com/AUTOMATIC1111/stable-diffusion-webui
fi

cd stable-diffusion-webui

echo "📦 Setup Conda env untuk WebUI..."
if ! conda env list | grep -q "sdwebui"; then
    conda create -y -n sdwebui python=3.10
fi
conda activate sdwebui

echo "📦 Install PyTorch dengan MPS..."
pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cpu

echo "📦 Install dependencies WebUI..."
pip install -r requirements_versions.txt || pip install -r requirements.txt

cd ..

# ---------------------------------------------------------
# 4. Setup Kohya-SS (LoRA Trainer)
# ---------------------------------------------------------
echo "📂 Clone Kohya-SS..."
if [ ! -d "kohya_ss" ]; then
    git clone https://github.com/bmaltais/kohya_ss.git
fi

cd kohya_ss

echo "📦 Setup Conda env untuk Kohya..."
if ! conda env list | grep -q "kohya"; then
    conda create -y -n kohya python=3.10
fi
conda activate kohya

echo "📦 Install dependencies Kohya..."
pip install -r requirements.txt

cd ..

# ---------------------------------------------------------
# 5. Tamat
# ---------------------------------------------------------
echo "✅ Setup selesai!"
echo ""
echo "👉 Start Stable Diffusion WebUI:"
echo "   cd stable-diffusion-webui && conda activate sdwebui && python launch.py --use-mps"
echo ""
echo "👉 Start Kohya-SS GUI (LoRA training):"
echo "   cd kohya_ss && conda activate kohya && python kohya_gui.py --use-mps"
echo ""
echo "🎉 Semua siap! Selamat mencuba 🚀"
