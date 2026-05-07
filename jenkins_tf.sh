#STEP-1: Installing Git and Maven
yum install git maven yum-utils -y

#STEP-2: Installing Terraform
sudo yum-config-manager --add-repo https://rpm.releases.hashicorp.com/AmazonLinux/hashicorp.repo
sudo yum install -y terraform

#STEP-3: Repo Information (jenkins.io --> download -- > redhat)
sudo wget -O /etc/yum.repos.d/jenkins.repo https://pkg.jenkins.io/redhat-stable/jenkins.repo
sudo rpm --import https://pkg.jenkins.io/redhat-stable/jenkins.io-2023.key

#STEP-4: Download Java 21 and Jenkins
sudo yum install java-21-amazon-corretto -y
yum install jenkins -y
sudo mount -o remount,size=2G /tmp

#STEP-5: Start and check the JENKINS Status
systemctl start jenkins.service
systemctl status jenkins.service

#STEP-6: Auto-Start Jenkins
chkconfig jenkins on

