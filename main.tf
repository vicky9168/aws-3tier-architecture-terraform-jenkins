# Create VPC
resource "aws_vpc" "my_vpc" {
  cidr_block = var.vpc_cidr

  tags = {
    Name = "Terra-VPC"
  }
}

# Web Public Subnets
resource "aws_subnet" "web_subnet_1" {
  vpc_id                  = aws_vpc.my_vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "ap-south-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "Web-1a"
  }
}

resource "aws_subnet" "web_subnet_2" {
  vpc_id                  = aws_vpc.my_vpc.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "ap-south-1b"
  map_public_ip_on_launch = true

  tags = {
    Name = "Web-1b"
  }
}

# Application Private Subnets
resource "aws_subnet" "application_subnet_1" {
  vpc_id            = aws_vpc.my_vpc.id
  cidr_block        = "10.0.11.0/24"
  availability_zone = "ap-south-1a"

  tags = {
    Name = "Application-1a"
  }
}

resource "aws_subnet" "application_subnet_2" {
  vpc_id            = aws_vpc.my_vpc.id
  cidr_block        = "10.0.12.0/24"
  availability_zone = "ap-south-1b"

  tags = {
    Name = "Application-1b"
  }
}

# Database Private Subnets
resource "aws_subnet" "database_subnet_1" {
  vpc_id            = aws_vpc.my_vpc.id
  cidr_block        = "10.0.21.0/24"
  availability_zone = "ap-south-1a"

  tags = {
    Name = "Database-1a"
  }
}

resource "aws_subnet" "database_subnet_2" {
  vpc_id            = aws_vpc.my_vpc.id
  cidr_block        = "10.0.22.0/24"
  availability_zone = "ap-south-1b"

  tags = {
    Name = "Database-1b"
  }
}

# Internet Gateway
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.my_vpc.id

  tags = {
    Name = "Terra-IGW"
  }
}

# Route Table
resource "aws_route_table" "web_rt" {
  vpc_id = aws_vpc.my_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "WebRT"
  }
}

# Route Table Association
resource "aws_route_table_association" "web_association_1" {
  subnet_id      = aws_subnet.web_subnet_1.id
  route_table_id = aws_route_table.web_rt.id
}

resource "aws_route_table_association" "web_association_2" {
  subnet_id      = aws_subnet.web_subnet_2.id
  route_table_id = aws_route_table.web_rt.id
}

# Web Security Group
resource "aws_security_group" "webserver_sg" {
  name        = "webserver-sg"
  description = "Allow HTTP and SSH"
  vpc_id      = aws_vpc.my_vpc.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Application Security Group
resource "aws_security_group" "appserver_sg" {
  name        = "appserver-sg"
  description = "Allow App Traffic"
  vpc_id      = aws_vpc.my_vpc.id

  ingress {
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Database Security Group
resource "aws_security_group" "database_sg" {
  name        = "database-sg"
  description = "Allow MySQL"
  vpc_id      = aws_vpc.my_vpc.id

  ingress {
    from_port   = 3306
    to_port     = 3306
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Web EC2 Instances
resource "aws_instance" "webserver1" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  availability_zone      = "ap-south-1a"
  key_name               = var.key_name
  subnet_id              = aws_subnet.web_subnet_1.id
  vpc_security_group_ids = [aws_security_group.webserver_sg.id]

  user_data = file("apache.sh")

  tags = {
    Name = "WebServer-1"
  }
}

resource "aws_instance" "webserver2" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  availability_zone      = "ap-south-1b"
  key_name               = var.key_name
  subnet_id              = aws_subnet.web_subnet_2.id
  vpc_security_group_ids = [aws_security_group.webserver_sg.id]

  user_data = file("apache.sh")

  tags = {
    Name = "WebServer-2"
  }
}

# Application EC2 Instances
resource "aws_instance" "appserver1" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  availability_zone      = "ap-south-1a"
  key_name               = var.key_name
  subnet_id              = aws_subnet.application_subnet_1.id
  vpc_security_group_ids = [aws_security_group.appserver_sg.id]

  tags = {
    Name = "AppServer-1"
  }
}

resource "aws_instance" "appserver2" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  availability_zone      = "ap-south-1b"
  key_name               = var.key_name
  subnet_id              = aws_subnet.application_subnet_2.id
  vpc_security_group_ids = [aws_security_group.appserver_sg.id]

  tags = {
    Name = "AppServer-2"
  }
}

# DB Subnet Group
resource "aws_db_subnet_group" "default" {
  name = "main"

  subnet_ids = [
    aws_subnet.database_subnet_1.id,
    aws_subnet.database_subnet_2.id
  ]

  tags = {
    Name = "DBSubnetGroup"
  }
}

# RDS Instance
resource "aws_db_instance" "default" {
  allocated_storage      = 10
  db_name                = "mydb"
  engine                 = "mysql"
  engine_version         = "8.0.41"
  instance_class         = "db.t3.micro"
  username               = var.db_username
  password               = var.db_password
  skip_final_snapshot    = true
  db_subnet_group_name   = aws_db_subnet_group.default.name
  vpc_security_group_ids = [aws_security_group.database_sg.id]
}

# Application Load Balancer
resource "aws_lb" "external_elb" {
  name               = "External-LB"
  internal           = false
  load_balancer_type = "application"

  security_groups = [aws_security_group.webserver_sg.id]

  subnets = [
    aws_subnet.web_subnet_1.id,
    aws_subnet.web_subnet_2.id
  ]
}

# Target Group
resource "aws_lb_target_group" "external_elb" {
  name     = "ALB-TG"
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.my_vpc.id
}

# Target Group Attachment
resource "aws_lb_target_group_attachment" "web1" {
  target_group_arn = aws_lb_target_group.external_elb.arn
  target_id        = aws_instance.webserver1.id
  port             = 80
}

resource "aws_lb_target_group_attachment" "web2" {
  target_group_arn = aws_lb_target_group.external_elb.arn
  target_id        = aws_instance.webserver2.id
  port             = 80
}

# Listener
resource "aws_lb_listener" "external_elb" {
  load_balancer_arn = aws_lb.external_elb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.external_elb.arn
  }
}

# S3 Bucket
resource "aws_s3_bucket" "example" {
  bucket = var.bucket_name

  tags = {
    Name        = var.bucket_name
    Environment = "Dev"
  }
}