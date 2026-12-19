#!/bin/bash

dnf update -y

dnf install nginx -y

systemctl enable nginx
systemctl start nginx

cat <<EOF > /usr/share/nginx/html/index.html
<!DOCTYPE html>
<html>
<head>
    <title>Terraform Automation Project</title>
</head>
<body>
    <h1>Welcome!</h1>
    <h2>AWS Infrastructure Automation Using Terraform</h2>
    <p>EC2 instance deployed successfully using Terraform.</p>
    <p>Nginx is running successfully.</p>
</body>
</html>
EOF