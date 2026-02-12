exit
sudo -v
exit
chmod 700 .ssh/
exit
chmod 600 .ssh/authorized_keys
exit
chmod 600 .ssh/authorized_keys
exit
chmod 600 .ssh/authorized_keys
pwd
ls
cd .ssh
ls
rmdir authorized.keys
rm authorized.keys
ls
exit
ip a
su root
poweroff
shutdown
sudo systemctl poweroff
pwd
ls
cd .ssh
ls
cs authorized_keys 
cd authorized_keys 
ls tree
tree
su
sudo apt update
sudo apt install -y ca-certificates curl gnupg
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/debian/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
sudo chmod a+r /etc/apt/keyrings/docker.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \ $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \ sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo mkdir -p /etc/apt/sources.list.d/
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \ $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \ sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt install build-essential dkmslinux-headers-$(uname -r)
sudo apt install build-essential dkms linux-headers-$(uname -r)
sudo apt install build-essential dkms linux-headers-amd64
sudo sh ./VBoxLinuxAdditions.run
sudo reboot
[200~curl -fsSL https://download.docker.com/linux/debian/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg~
curl -fsSL https://download.docker.com/linux/debian/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
sudo chmod a+r /etc/apt/keyrings/docker.gpg 
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \ 
https://download.docker.com/linux/debian \ 
$(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \ 
sudo tee /etc/apt/sources.list.d/docker.list > /dev/null 
[200~echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \ 
https://download.docker.com/linux/debian \ 
$(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \ 
sudo tee /etc/apt/sources.list.d/docker.list > /dev/null 
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \ 
https://download.docker.com/linux/debian \ 
$(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \ 
sudo tee /etc/apt/sources.list.d/docker.list > /dev/null 
curl -fsSL https://download.docker.com/linux/debian/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg 
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \ 
https://download.docker.com/linux/debian \ 
$(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \ 
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/debian $(. /etc/os-release && echo "$VERSION_CODENAME") stable"   | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
apt policy docker-ce
sudo sed -i 's/stable/bookworm/' /etc/apt/sources.list.d/docker.list
sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
sudo apt update
sudo apt install -y docker.io docker-compose-v2
sudo systemctl enable --now docker
sudo usermod -aG docker $USER  # Cierra/reabre terminal después
docker --version  # Verifica (sin sudo)
su
whoami   # Tu usuario normal
pwd      # ~/docker-webapp
ls -la   # Dockerfile app.js package.json public/
docker build -t mi-webapp-maria .
cd ~
rm -rf docker-webapp
mkdir docker-webapp
cd docker-webapp
# app.js
cat > app.js << 'EOF'
const express = require('express');
const app = express();
const PORT = 3000;
app.use(express.static('public'));
app.listen(PORT, () => {
  console.log(`Servidor en http://localhost:${PORT}`);
});
EOF

# package.json
cat > package.json << 'EOF'
{
  "name": "docker-webapp",
  "version": "1.0.0",
  "main": "app.js",
  "scripts": { "start": "node app.js" },
  "dependencies": { "express": "^4.18.2" }
}
EOF

# Dockerfile (SIN espacios raros)
cat > Dockerfile << 'EOF'
FROM node:18-alpine
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
EXPOSE 3000
CMD ["npm", "start"]
EOF

# public/index.html (TU nombre: maria-profesor)
mkdir public
cat > public/index.html << 'EOF'
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Mi web Docker</title>
<link rel="stylesheet" href="styles.css">



cat > public/styles.css << 'EOF'
body { font-family: Arial, sans-serif; background-color: #f8f9fa; color: #333; text-align


cat > public/styles.css << 'EOF'
body {
  font-family: Arial, sans-serif;
  background-color:


pwd              # /home/maria-profesor/docker-webapp
ls -la           # Dockerfile app.js package.json public/
cat Dockerfile | head -3  # FROM node:18-alpine
# BUILD (usa tu nombre)
docker build -t mi-webapp-maria-profesor .
docker run -d -p 8080:3000 --name contenedor-webapp mi-webapp-maria-profesor
docker ps
sudo docker run -d -p 8080:3000 --name contenedor-webapp mi-webapp-maria-profesor
sudo docker ps
sudo usermod -aG docker maria-profesor
**CIERRA terminal completamente, abre nueva**
docker ps  # Ahora sin sudo
sudo docker run -d -p 8080:3000 --name contenedor-webapp mi-webapp-maria-profesor
sudo docker ps
sudo docker images              # Ver todas imágenes
sudo docker run -d -p 8080:3000 --name contenedor-webapp mi-webapp-maria-profesor
sudo docker ps
cd ~/docker-webapp
sudo docker build -t mi-webapp-maria-profesor .
sudo docker images  # AHORA sí aparece tu imagen
sudo docker run -d -p 8080:3000 --name contenedor-webapp mi-webapp-maria-profesor
sudo docker ps      # Contenedor UP
sudo system status docker
sudo systemctl status docker
sudo docker logs contenedor-webapp
cd ~/docker-webapp
cat > app.js << 'EOF'
const express = require('express');
const path = require('path');
const app = express();
const PORT = 3000;

// Servir static
app.use(express.static('public'));

// Ruta raíz → index.html
app.get('/', (req, res) => {
  res.sendFile(path.join(__dirname

cd ~/docker-webapp
sudo docker build -t mi-webapp-maria-profesor . 
sudo docker rm -f contenedor-webapp
sudo docker run -d -p 8080:3000 --name contenedor-webapp mi-webapp-maria-profesor


sudo docker build -t mi-webapp-maria-profesor .
cd ~/docker-webapp
sudo docker rm -f contenedor-webapp
sudo docker run -d -p 8080:3000 --name contenedor-webapp   -v $(pwd):/app node:18-alpine sh -c "cd /app && npm install express && node app.js"
sudo docker ps
curl http://localhost:8080
sudo docker stop contenedor-webapp
sudo docker rm contenedor-webapp
cd ~/docker-webapp
cat > app.js << 'EOF'
const express = require('express');
const path = require('path');
const app = express();
const PORT = 3000;

app.use(express.static('public'));

app.get('/', (req


Ctrl+C
sudo docker build -t mi-webapp-maria-profesor . &
# Build en background
sudo docker rm -f contenedor-webapp
sudo docker run -d -p 8080:3000 --name contenedor-webapp mi-webapp-maria-profesor
curl http://localhost:8080/index.html
# O navegador: http://localhost:8080/index.html
# Limpia
sudo docker rm -f contenedor-webapp
sudo docker rmi mi-webapp-maria-profesor || true
# Ejecuta DIRECTO sin Dockerfile (tu código montado)
sudo docker run -d -p 8080:3000 --name contenedor-webapp   -v $(pwd):/app -w /app node:18-alpine   sh -c "npm init -y && npm i express && node app.js"
undefined
cd ~/docker-webapp
sudo docker run -d -p 8080:3000 --name contenedor-webapp   -v $(pwd):/app node:18-alpine   "npm install express && node app.js"
sudo docker stop contenedor-webapp
sudo docker rm contenedor-webapp
sudo docker run -d -p 8080:3000 --name contenedor-webapp   -v $(pwd):
cd ~/docker-webapp
sudo docker run -d -p 8080:3000 --name contenedor-webapp   -v $(pwd):/app -w /
undefined
cd ~/docker-webapp
sudo docker run -d -p 8080:3000 --name contenedor-webapp\ -v $(pwd):app -w /
sudo docker stop contenedor-webapp 2>/dev/null || true
sudo docker rm contenedor-webapp
undefined
sudo docker run -d -p 8080:3000 -v $(pwd):/app --name contenedor-webapp node:18-alpine "npm i express && node app.js"
sudo docker ps
curl http://localhost:8080
sudo docker ps
sudo docker logs contenedor-webapp
curl http://localhost:8080
undefined
sudo docker rm contenedor-webapp 2>/dev/null || true
sudo docker run -d -p 8080:3000 --name contenedor-webapp -v $(pwd):/app node:18-alpine "cd /app && npm i express && node app

undefined
