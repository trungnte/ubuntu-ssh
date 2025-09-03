# Overview

I am trying to remote ssh to my VPS but it takes time to hire VPS, setup VPS and manage them.
To save time develop application, I want to use docker to test it first. That's why I create this repo

# Detail

Setting up SSH access within an Ubuntu Docker container allows for remote access and management of the container. This process involves creating a Dockerfile to build a custom image with SSH capabilities.

Steps to set up SSH in an Ubuntu Docker Container:

>Note: Using a fixed root password and permitting root login is generally not recommended for production >environments due to security risks. SSH key-based authentication and non-root users are preferred.

### Build the Docker image: Navigate to the directory containing your Dockerfile and run:

```sh
docker build -t ubuntu-ssh-server .
```
### Run the Docker container: Map a host port to the container's SSH port (22).

```sh
docker run -d -p 2222:22 --name my-ubuntu-ssh-container ubuntu-ssh-server
```

### Test ssh from host

This command runs the container in detached mode (-d), maps host port 2222 to container port 22, and names the container my-ubuntu-ssh-container. Connect to the container via SSH.

```sh
ssh root@localhost -p 2222
```