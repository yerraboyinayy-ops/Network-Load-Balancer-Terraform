resource "aws_instance" "my_instance" {
  ami             = "ami-04b70fa74e45c3917"
  instance_type   = "t3.micro"
  subnet_id       = aws_subnet.subnet1.id
  security_groups = [aws_security_group.web_sg.id]
  associate_public_ip_address = true

  user_data = <<-EOF
              #!/bin/bash
              apt update -y
              apt install -y busybox
              echo "Hello, World! from instance 1" > index.html
              nohup busybox httpd -f -p 80 &
              EOF

  tags = {
    Name = "Network_Load_Balancer_Task"
  }
}

resource "aws_instance" "my_instance_2" {
  ami             = "ami-04b70fa74e45c3917"
  instance_type   = "t3.micro"
  subnet_id       = aws_subnet.subnet2.id
  security_groups = [aws_security_group.web_sg.id]
  associate_public_ip_address = true

  user_data = <<-EOF
              #!/bin/bash
              apt update -y
              apt install -y busybox
              echo "Hello, World! from instance 2" > index.html
              nohup busybox httpd -f -p 80 &
              EOF

  tags = {
    Name = "Network_Load_Balancer_Task_2"
  }
}
