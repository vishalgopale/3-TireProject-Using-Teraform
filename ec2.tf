resource "aws_launch_template" "web" {
  name_prefix   = "${var.project_name}-web-"
  image_id      = data.aws_ssm_parameter.al2023_ami.value
  instance_type = var.instance_type

  vpc_security_group_ids = [aws_security_group.web.id]
  user_data = base64encode(templatefile("${path.module}/install-apache.sh", {}))

  monitoring { enabled = true }

  tag_specifications {
    resource_type = "instance"
    tags = { Name = "${var.project_name}-web", Tier = "web" }
  }

  lifecycle { create_before_destroy = true }
}

resource "aws_launch_template" "app" {
  name_prefix   = "${var.project_name}-app-"
  image_id      = data.aws_ssm_parameter.al2023_ami.value
  instance_type = var.instance_type

  vpc_security_group_ids = [aws_security_group.app.id]
  user_data = base64encode(<<-USERDATA
    #!/bin/bash
    set -euxo pipefail
    dnf update -y
    dnf install -y python3
    mkdir -p /opt/app
    cat > /opt/app/server.py <<'PY'
    from http.server import BaseHTTPRequestHandler, HTTPServer
    class Handler(BaseHTTPRequestHandler):
        def do_GET(self):
            body = b"Application tier is healthy\\n"
            self.send_response(200)
            self.send_header("Content-Type", "text/plain")
            self.send_header("Content-Length", str(len(body)))
            self.end_headers()
            self.wfile.write(body)
    HTTPServer(("0.0.0.0", 8080), Handler).serve_forever()
    PY
    cat > /etc/systemd/system/three-tier-app.service <<'SERVICE'
    [Unit]
    Description=Sample 3-tier application service
    After=network.target
    [Service]
    ExecStart=/usr/bin/python3 /opt/app/server.py
    Restart=always
    User=root
    [Install]
    WantedBy=multi-user.target
    SERVICE
    systemctl daemon-reload
    systemctl enable --now three-tier-app
  USERDATA
  )

  monitoring { enabled = true }

  tag_specifications {
    resource_type = "instance"
    tags = { Name = "${var.project_name}-app", Tier = "app" }
  }

  lifecycle { create_before_destroy = true }
}
