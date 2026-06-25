# WhatsApp Bot - Deploy VPS

Versão do projeto para hospedagem em VPS (Oracle Cloud, Railway, Render, etc).

## Opção 1: Railway.app (mais fácil)

1. Crie conta em https://railway.app
2. "New Project" > "Deploy from GitHub repo"
3. Selecione o repositório `WhatsApp-Bot`
4. O Railway detecta automaticamente o `Procfile`
5. Deploy automático!

## Opção 2: Render.com

1. Crie conta em https://render.com
2. "New" > "Web Service"
3. Conecte o GitHub
4. Build Command: `cd server && npm install`
5. Start Command: `cd server && node server.js`

## Opção 3: VPS com Docker

```bash
# Instalar Docker
curl -fsSL https://get.docker.com | sudo sh

# Clonar e rodar
git clone https://github.com/HernCst2007/WhatsApp-Bot.git
cd WhatsApp-Bot
docker-compose up -d
```

## Opção 4: VPS manual (Ubuntu)

```bash
# Instalar Node.js
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt-get install -y nodejs

# Clonar e rodar
git clone https://github.com/HernCst2007/WhatsApp-Bot.git
cd WhatsApp-Bot/server
npm install
node server.js

# Para rodar 24h com screen
screen -S bot
node server.js
# Ctrl+A, D para desanexar
```

## Auto-start no boot (VPS)

```bash
sudo nano /etc/systemd/system/whatsapp-bot.service
```

```ini
[Unit]
Description=WhatsApp Bot
After=network.target

[Service]
Type=simple
User=ubuntu
WorkingDirectory=/home/ubuntu/WhatsApp-Bot/server
ExecStart=/usr/bin/node server.js
Restart=always

[Install]
WantedBy=multi-user.target
```

```bash
sudo systemctl enable whatsapp-bot
sudo systemctl start whatsapp-bot
```

## Gerenciar

```bash
# Status
sudo systemctl status whatsapp-bot

# Reiniciar
sudo systemctl restart whatsapp-bot

# Logs
sudo journalctl -u whatsapp-bot -f
```
