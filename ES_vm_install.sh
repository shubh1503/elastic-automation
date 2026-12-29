#!/bin/bash
# Function to prompt for version and download/install Elasticsearch
install_elasticsearch() {
  read -p "Enter Elasticsearch version (e.g., 8.15.1): " es_version
  wget https://artifacts.elastic.co/downloads/elasticsearch/elasticsearch-$es_version-x86_64.rpm
  sudo rpm --install elasticsearch-$es_version-x86_64.rpm
}
# Function to prompt for version and download/install Kibana
install_kibana() {
  read -p "Enter Kibana version (e.g., 8.15.1): " kibana_version
  wget https://artifacts.elastic.co/downloads/kibana/kibana-$es_version-x86_64.rpm
  sudo rpm --install kibana-$es_version-x86_64.rpm
}
# Install Elasticsearch
install_elasticsearch
# Install Kibana
install_kibana
# Reload systemd manager configuration
sudo /bin/systemctl daemon-reload
# Enable services
sudo /bin/systemctl enable kibana.service
sudo /bin/systemctl enable elasticsearch.service
# Start services
sudo systemctl start elasticsearch.service
sudo systemctl start kibana.service
# Stop services
sudo systemctl stop kibana.service
sudo systemctl stop elasticsearch.service
# Update the password for kibana_system
sudo /usr/share/elasticsearch/bin/elasticsearch-reset-password -u kibana_system -i
# Update the IP in kibana.yml
ip_address=$(hostname -I | awk '{print $1}')
sudo sed -i "s/^#*server.host:.*/server.host: \"$ip_address\"/" /etc/kibana/kibana.yml
# Copy certificates
cp -R certs/ ../kibana
# Restart services
sudo systemctl start elasticsearch.service
sudo systemctl start kibana.service
