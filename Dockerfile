# Ubuntu 25.04
ARG BASE_CONTAINER=ubuntu:25.10@sha256:a61c057b4f69200ecf031519a20db79b8683837ba1dc2a59458d333eb75b174d
FROM ${BASE_CONTAINER}

USER root

RUN apt-get update && \
    apt-get install -yq openssh-server && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Set a root password (for demonstration, consider using SSH keys in production)
RUN echo 'root:your_password' | chpasswd

# Permit root login via SSH (for demonstration, consider creating a non-root user)
RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config

# Expose the SSH port
EXPOSE 22

# Start the SSH service when the container starts
CMD ["/usr/sbin/sshd", "-D"]
