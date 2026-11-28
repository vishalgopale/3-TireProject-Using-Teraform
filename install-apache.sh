#!/bin/bash
set -euxo pipefail
dnf update -y
dnf install -y httpd
systemctl enable --now httpd

cat > /var/www/html/index.html <<'HTML'
<!doctype html>
<html>
<head><title>Highly Available 3-Tier App</title></head>
<body>
  <h1>Welcome to the Highly Available 3-Tier Architecture</h1>
  <p>Served by the web tier (Apache on Amazon Linux 2023).</p>
  <p>Path /api/ is routed by the load balancer to the private application tier.</p>
</body>
</html>
HTML

# Simple reverse proxy for requests that reach the web instance directly.
# The ALB also has a dedicated /api/* rule forwarding to the app target group.
