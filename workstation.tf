module "workstation" {
  source = "terraform-aws-modules/ec2-instance/aws"

  name = "workstation"

  instance_type          = "t3.micro"
  vpc_security_group_ids = [var.sg_id]
  subnet_id              = var.public_subnet_id

  ami       = data.aws_ami.prashanth.id
  user_data = file("workstation.sh")

  root_block_device = {
    size                  = 50
    type                  = "gp3"
    encrypted             = true
    delete_on_termination = true
  }

  tags = {
    Name = "workstation"
  }
}

