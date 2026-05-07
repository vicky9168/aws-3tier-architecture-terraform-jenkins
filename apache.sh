#! /bin/bash
yum install httpd git -y

#start Apache
systemctl start httpd
systemctl enable httpd

#default apache path
cd /var/www/html/

# Remove default Apache page
rm -rf *

# Clone repo
git clone https://github.com/vicky9168/hotstar-clone.git

# Move files to root
mv hotstar-clone/* .

# Restart Apache
systemctl restart httpd

