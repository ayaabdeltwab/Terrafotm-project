resource "aws_launch_template" "this" {
  name_prefix   = "asg-launch-template-"
  image_id      = var.ami_id
  instance_type = var.instance_type
  key_name      = var.key_pair_name

  vpc_security_group_ids = [var.security_group_id]

  user_data = base64encode(<<-EOF
    #!/bin/bash
    yum update -y
    yum install -y python3 python3-pip git
    pip3 install flask

    cd /home/ec2-user

    cat > app.py <<EOL
    from flask import Flask
    app = Flask(__name__)

    @app.route('/')
    def home():
        return "Flask app deployed via Auto Scaling Group with Launch Template"

    if __name__ == '__main__':
        app.run(host='0.0.0.0', port=80)
    EOL

    nohup python3 app.py > app.log 2>&1 &
  EOF
  )

  tag_specifications {
    resource_type = "instance"
    tags = merge(
      {
        Name = var.instance_name_prefix
      },
      var.common_tags
    )
  }
}

resource "aws_autoscaling_group" "this" {
  name                      = var.asg_name
  desired_capacity          = var.desired_capacity
  min_size                  = var.min_size
  max_size                  = var.max_size
  vpc_zone_identifier       = var.subnet_ids
  target_group_arns         = [var.target_group_arn]

  launch_template {
    id      = aws_launch_template.this.id
    version = "$Latest"
  }

  health_check_type         = "EC2"
  health_check_grace_period = 30

  tag {
    key                 = "Name"
    value               = var.instance_name_prefix
    propagate_at_launch = true
  }

  dynamic "tag" {
    for_each = var.common_tags
    content {
      key                 = tag.key
      value               = tag.value
      propagate_at_launch = true
    }
  }
}