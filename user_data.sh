#!/bin/bash
yum update -y
yum install -y git nodejs npm

# Install PM2 to run the app in background
npm install pm2@latest -g

# Clone Strapi template
cd /home/ec2-user
git clone https://github.com/strapi/strapi-template-blog.git
cd strapi-template-blog

npm install
pm2 start npm --name "strapi" -- start

# Make sure PM2 restarts on reboot
pm2 startup systemd
pm2 save
