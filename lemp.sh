sudo yum update -y
sudo yum install nginx mariadb105-server php php-fpm -y
sudo systemctl start nginx mariadb php-fpm
sudo systemctl enable nginx mariadb php-fpm
cd /usr/share/nginx/html
echo "<h1>Welcome to my demo website</h1>" | sudo tee index.html
