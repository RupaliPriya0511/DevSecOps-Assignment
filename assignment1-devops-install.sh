#!/bin/bash

# Assignment 1: Install Docker, Git, and Jenkins on Linux VM
# Author: DevOps Automation Script

set -e  # Exit on any error

echo "Starting DevOps tools installation..."

# Update system packages
echo "Updating system packages..."
sudo apt update && sudo apt upgrade -y

# Install system prerequisites
echo "Installing prerequisites..."
sudo apt install -y curl wget apt-transport-https ca-certificates gnupg lsb-release

# Install Git
echo "Installing Git..."
sudo apt install -y git
git --version

# Install Docker
echo "Installing Docker..."
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io

# Start Docker service
sudo systemctl start docker
sudo systemctl enable docker

# Add current user to docker group
sudo usermod -aG docker $USER

# Install Java (required for Jenkins)
echo "Installing Java..."
sudo apt install -y openjdk-11-jdk

# Install Jenkins
echo "Installing Jenkins..."
curl -fsSL https://pkg.jenkins.io/debian-stable/jenkins.io.key | sudo tee /usr/share/keyrings/jenkins-keyring.asc > /dev/null
echo deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable binary/ | sudo tee /etc/apt/sources.list.d/jenkins.list > /dev/null
sudo apt update
sudo apt install -y jenkins

# Start Jenkins service
sudo systemctl start jenkins
sudo systemctl enable jenkins

# Open firewall ports for Jenkins (8080)
sudo ufw allow 8080
sudo ufw --force enable

# Verify installations
echo "Verifying installations..."
echo "Git version: $(git --version)"
echo "Docker version: $(docker --version)"
echo "Java version: $(java -version 2>&1 | head -n 1)"
echo "Jenkins status: $(sudo systemctl is-active jenkins)"
echo "Docker status: $(sudo systemctl is-active docker)"

echo "Installation completed successfully!"
echo "Jenkins is running on: http://localhost:8080"
echo "Initial Jenkins admin password:"
sudo cat /var/lib/jenkins/secrets/initialAdminPassword

echo "Please log out and log back in for Docker group changes to take effect."