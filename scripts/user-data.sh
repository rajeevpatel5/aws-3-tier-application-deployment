#!/bin/bash
set -euxo pipefail

dnf update -y
dnf install -y nginx awscli

cat <<'EOF' > /usr/share/nginx/html/index.html
<!doctype html>
<html>
  <head>
    <meta charset="utf-8" />
    <title>AWS 3-Tier App</title>
  </head>
  <body style="font-family: Arial, sans-serif; margin: 2rem;">
    <h1>AWS 3-Tier Application Deployment</h1>
    <p>Served from EC2 instance behind ALB and Auto Scaling.</p>
    <p>If you can read this page, your app tier is healthy.</p>
  </body>
</html>
EOF

systemctl enable nginx
systemctl start nginx
