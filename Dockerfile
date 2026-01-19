# Maman 12 - Docker Task
# Student: Tal Vinik
# ID: [316282136]

FROM ubuntu:16.04

# 1. Install dependencies required for xv6
RUN apt-get update && apt-get install -y \
    git \
    make \
    gcc \
    gcc-multilib \
    qemu-system-x86 \
    libc6-dev

# 2. Set the working directory inside the container
WORKDIR /usr/src/xv6

# 3. Clone the original xv6 repository from MIT
RUN git clone https://github.com/mit-pdos/xv6-public.git .

# 4. Fix permissions for Perl scripts
RUN chmod +x *.pl

# 5. Set the default command to bash
CMD ["/bin/bash"]