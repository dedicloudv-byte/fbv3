#!/bin/bash

# Script Instalasi Otomatis untuk Telegram Facebook Mass Report Bot
# Script ini akan menginstall semua dependencies yang dibutuhkan

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🚀 Telegram Facebook Mass Report Bot - Installer"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Check if running as root
if [ "$EUID" -eq 0 ]; then 
    echo "⚠️  Jangan jalankan sebagai root! Gunakan user biasa."
    exit 1
fi

# Check Node.js
echo "📋 Step 1/7: Checking Node.js..."
if ! command -v node &> /dev/null; then
    echo "❌ Node.js tidak terinstall!"
    echo "📥 Installing Node.js 18.x..."
    
    # Install Node.js
    curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
    sudo apt install -y nodejs
    
    if ! command -v node &> /dev/null; then
        echo "❌ Gagal install Node.js!"
        exit 1
    fi
fi

NODE_VERSION=$(node --version)
echo "✅ Node.js terinstall: $NODE_VERSION"

# Check npm
if ! command -v npm &> /dev/null; then
    echo "❌ npm tidak terinstall!"
    exit 1
fi

NPM_VERSION=$(npm --version)
echo "✅ npm terinstall: $NPM_VERSION"
echo ""

# Update system packages
echo "📋 Step 2/7: Updating system packages..."
sudo apt update
sudo apt upgrade -y
echo "✅ System updated"
echo ""

# Install system dependencies
echo "📋 Step 3/7: Installing system dependencies..."
sudo apt install -y \
    libnss3 \
    libnspr4 \
    libatk1.0-0 \
    libatk-bridge2.0-0 \
    libcups2 \
    libdrm2 \
    libxkbcommon0 \
    libxcomposite1 \
    libxdamage1 \
    libxfixes3 \
    libxrandr2 \
    libgbm1 \
    libasound2 \
    libatspi2.0-0 \
    libu2f-udev \
    libvulkan1 \
    xvfb \
    libgtk-3-0 \
    libgdk-pixbuf2.0-0 \
    libcairo2 \
    wget \
    curl \
    git \
    unzip \
    htop \
    tmux \
    nano

echo "✅ System dependencies installed"
echo ""

# Install PM2
echo "📋 Step 4/7: Installing PM2..."
if ! command -v pm2 &> /dev/null; then
    sudo npm install -g pm2
    echo "✅ PM2 installed"
else
    echo "✅ PM2 already installed"
fi
echo ""

# Install Node.js dependencies
echo "📋 Step 5/7: Installing Node.js dependencies..."
if [ ! -f "package.json" ]; then
    echo "❌ package.json tidak ditemukan!"
    echo "📁 Pastikan Anda berada di direktori project yang benar."
    exit 1
fi

npm install
echo "✅ Node.js dependencies installed"
echo ""

# Install Playwright Browsers
echo "📋 Step 6/7: Installing Playwright Browsers..."
echo "⏳ Ini mungkin memakan waktu 2-5 menit..."
npx playwright install chromium
echo "✅ Chromium installed"

echo "📋 Installing Playwright system dependencies..."
npx playwright install-deps chromium
echo "✅ Playwright dependencies installed"
echo ""

# Create necessary directories
echo "📋 Step 7/7: Creating directories..."
mkdir -p data/screenshots
mkdir -p data/backups
mkdir -p logs
mkdir -p src/config
mkdir -p src/modules
echo "✅ Directories created"
echo ""

# Check .env file
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📝 Configuration"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

if [ ! -f ".env" ]; then
    echo "⚠️  .env file tidak ditemukan!"
    echo "📝 Creating .env file from example..."
    
    if [ -f ".env.example" ]; then
        cp .env.example .env
        echo "✅ .env file created"
        echo ""
        echo "⚠️  PENTING: Anda harus mengedit file .env!"
        echo "📝 Isi: TELEGRAM_BOT_TOKEN dan ADMIN_ID"
        echo ""
        echo "🔧 Edit dengan perintah: nano .env"
        echo ""
        read -p "Tekan Enter untuk edit .env sekarang..."
        nano .env
    else
        echo "❌ .env.example tidak ditemukan!"
        echo "📝 Creating minimal .env file..."
        cat > .env << EOL
# Telegram Bot Token (Wajib - Dapatkan dari @BotFather)
TELEGRAM_BOT_TOKEN=your_bot_token_here

# Admin ID (Opsional - Untuk notifikasi error)
ADMIN_ID=your_admin_id_here

# Browser Configuration
HEADLESS=true
EOL
        echo "✅ .env file created"
        echo ""
        echo "⚠️  PENTING: Edit file .env dan isi TELEGRAM_BOT_TOKEN!"
        nano .env
    fi
else
    echo "✅ .env file sudah ada"
    echo ""
fi

# Verify .env
if grep -q "your_bot_token_here" .env; then
    echo "⚠️  TELEGRAM_BOT_TOKEN belum diisi!"
    echo "📝 Edit file .env: nano .env"
    echo ""
    read -p "Tekan Enter untuk edit .env sekarang..."
    nano .env
fi

# Finish
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🎉 Instalasi Selesai!"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "✅ Semua dependencies terinstall!"
echo ""
echo "📋 Langkah Selanjutnya:"
echo "   1. Pastikan TELEGRAM_BOT_TOKEN sudah diisi di .env"
echo "   2. Jalankan bot: npm start"
echo "   3. Atau gunakan PM2: pm2 start src/index.js --name fb-report-bot"
echo ""
echo "📚 Dokumentasi:"
echo "   - README.md - Panduan lengkap"
echo "   - USAGE_GUIDE.md - Cara penggunaan"
echo "   - TROUBLESHOOTING.md - Troubleshooting"
echo ""
echo "🚀 Selamat menggunakan bot!"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"