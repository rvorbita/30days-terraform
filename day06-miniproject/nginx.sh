#!/bin/bash

sudo yum update -y
sudo yum install nginx -y
sudo echo "Hello World from $(hostname -f)" > /usr/share/nginx/html/index.html
sudo systemctl start nginx
sudo systemctl enable nginx