resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.myvpc.id

  tags = {
    Name = "testigw"
  }
}

resource "aws_route_table" "RT" {
  vpc_id = aws_vpc.myvpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "public route table"
  }

}

resource "aws_route_table_association" "rta1" {
  subnet_id      = aws_subnet.public_subnet_1.id
  route_table_id = aws_route_table.RT.id
}


resource "aws_launch_template" "webserver" {
  name_prefix   = "webserver"
  image_id      = "ami-04b4f1a9cf54c11d0"
  instance_type = "t2.micro"
  key_name = "blockopskeypair"


network_interfaces {
  associate_public_ip_address = true
  security_groups             = [aws_security_group.mywebsg.id]
}

  tag_specifications {
    resource_type = "instance"
    tags = {
      Name = "yusufblockopswebserver"
    }
  }
}

resource "aws_autoscaling_group" "webserver" {
  # availability_zones = ["us-east-1b", "us-east-1a"]
  desired_capacity   = 6
  max_size           = 8
  min_size           = 2
  vpc_zone_identifier = [aws_subnet.public_subnet_1.id, aws_subnet.private_subnet_2.id]

  launch_template {
    id      = aws_launch_template.webserver.id
    version = "$Latest"
  }

    tag {
    key                 = "Name"
    value               = "yusufblockopsautoasg"
    propagate_at_launch = true
  }

}

resource "aws_lb" "myalb" {
  name               = "myalb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.mywebsg.id]
  subnets            = [aws_subnet.public_subnet_1.id, aws_subnet.private_subnet_2.id]

  enable_deletion_protection = false

}

resource "aws_lb_target_group" "tg" {
  name     = "myTG"
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.myvpc.id

  health_check {
    path = "/"
    port = "traffic-port"
  }
}

resource "aws_lb_listener" "listener" {
  load_balancer_arn = aws_lb.myalb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    target_group_arn = aws_lb_target_group.tg.arn
    type             = "forward"
  }
}

resource "aws_autoscaling_attachment" "webserver" {
  autoscaling_group_name = aws_autoscaling_group.webserver.name
  lb_target_group_arn    = aws_lb_target_group.tg.arn
}
