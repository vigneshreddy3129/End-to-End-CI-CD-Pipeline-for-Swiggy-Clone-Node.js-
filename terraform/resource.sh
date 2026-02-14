#!/bin/bash


# Update system
sudo apt update -y

############################################
# Install Java 17 (Required for Jenkins)
############################################
sudo apt install fontconfig openjdk-17-jre -y
java -version

############################################
# Install Jenkins (Latest Stable via .deb)
############################################
curl -fsSL https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key | sudo tee \
/usr/share/keyrings/jenkins-keyring.asc > /dev/null
echo deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc] \
https://pkg.jenkins.io/debian-stable binary/ | sudo tee \
/etc/apt/sources.list.d/jenkins.list > /dev/null

sudo apt update
apt-cache policy jenkins

sudo apt install jenkins -y

sudo systemctl start jenkins
sudo systemctl enable jenkins
sudo systemctl status jenkin

############################################
# Install Docker
############################################
sudo apt install docker.io -y
sudo systemctl enable docker
sudo systemctl start docker

# Add ubuntu user to docker group
sudo usermod -aG docker ubuntu
sudo chmod 666 /var/run/docker.sock

############################################
# Run SonarQube Container
############################################
docker run -d --name sonar -p 9000:9000 sonarqube:lts-community

############################################
# Install Trivy
############################################
sudo apt install wget apt-transport-https gnupg lsb-release -y

wget -qO - https://aquasecurity.github.io/trivy-repo/deb/public.key \
| gpg --dearmor \
| sudo tee /usr/share/keyrings/trivy.gpg > /dev/null

echo "deb [signed-by=/usr/share/keyrings/trivy.gpg] \
https://aquasecurity.github.io/trivy-repo/deb $(lsb_release -sc) main" \
| sudo tee /etc/apt/sources.list.d/trivy.list

sudo apt update
sudo apt install trivy -y

