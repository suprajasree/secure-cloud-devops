
#!/bin/bash
set -eux

dnf update -y
dnf install -y docker git

systemctl enable docker
systemctl start docker

cd /opt
git clone https://github.com/suprajasree/secure-cloud-devops.git

cd /opt/secure-cloud-devops

docker build -t secure-cloud-devops:v1 .

docker run -d \
  --name secure-cloud-app \
  --restart unless-stopped \
  -p 80:5000 \
  secure-cloud-devops:v1
