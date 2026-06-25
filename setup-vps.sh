#!/bin/bash
# Setup para VPS (Ubuntu/Debian)
# Execute: bash setup-vps.sh

echo "=== Setup WhatsApp Bot para VPS ==="

# Instalar Node.js
if ! command -v node &> /dev/null; then
  echo "Instalando Node.js..."
  curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
  sudo apt-get install -y nodejs
fi

# Instalar Docker (opcional)
if ! command -v docker &> /dev/null; then
  echo "Instalando Docker..."
  curl -fsSL https://get.docker.com | sudo sh
  sudo usermod -aG docker $USER
fi

# Instalar dependencias
echo "Instalando dependencias..."
cd server
npm install

echo ""
echo "=== Setup completo! ==="
echo ""
echo "Para iniciar: node server.js"
echo "Ou com Docker: docker-compose up -d"
