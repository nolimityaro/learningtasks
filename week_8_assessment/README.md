# This is a project on CI/CD

It is attempting to install nginx on an exisiting ec2 instance.

## Prerequisites

Before you run this project, please ensure the following are configured to enable the workflow run without issues:

1. Add a secret called `EC2_HOST` and add the ip address of your instance to it.
2. Add a secret called `EC2_USER` and add the username of the ec2 instance to it (usually ubuntu, if the instance is an ubuntu machine).
3. Add a secret called `SSH_PRIVATE_KEY` and add the private key of the instance to it to enable the github actions runner have access to the ec2 instance via ssh.
