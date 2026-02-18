FROM python:3.12-slim

RUN apt-get update
RUN apt-get install -y \ 
      vim \
      gcc-riscv64-linux-gnu \
      qemu-user-static \