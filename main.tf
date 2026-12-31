# Create S3 bucket
resource "aws_s3_bucket" "demo_bucket" {
  bucket = var.bucket_name
  acl    = "private"

  tags = {
    Name        = "DemoS3Bucket"
    Environment = "Dev"
  }
}

# Create EC2 instance
resource "aws_instance" "demo_ec2" {
  ami = "ami-0fc5d935ebf8bc3bc"
  instance_type = var.ec2_instance_type
  key_name      = "trail-key-pair"
  user_data = file("${path.module}/scripts/install.sh")
  security_groups = ["default2"]

  tags = {
    Name        = "DemoEC2Instance"
    Environment = "Dev"
  }
}
