resource "aws_instance" "kind_instance" {
  ami           = data.aws_ami.kind_ubuntu.id
  instance_type = var.instance_type
  key_name = data.aws_key_pair.my_key.key_name
  vpc_security_group_ids = [aws_security_group.allow_tls.id]
  count = var.instance_count

  root_block_device {
    volume_size = "8"
    volume_type = "gp3"
  }

  tags = {
    Name = "Test"
  }
}

output "public_add" {
  value = aws_instance.kind_instance.*.public_ip
}

output "ssh_command" {
  value= [for ip in aws_instance.kind_instance[*].public_ip : 
    "ssh -i ${data.aws_key_pair.my_key.key_name}.pem ubuntu@${ip}"
  ]
}