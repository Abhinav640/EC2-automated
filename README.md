# Instant EC2

## Objective
It allows you to start your ec2 instance with ubuntu with a single command.

## Pre Requisite
1. You should have an aws account
2. You should have 1 ec2 key pair (for ssh)
3. Install Terraform
4. Configure AWS CLI

## Steps to use this
1. clone this repo
2. Add your key name in variable.tf
3. use Below comands to provision your ec2 instance
```
terraform init
```

```
terraform plan
```
```
terraform apply
```
To Destroy/terminate your provisioned instance

```
terraform destroy
```
For any Doubts you can DM me directly at
[My LinkedIn Profile](https://www.linkedin.com/in/abhinav-pathak1997devops/)