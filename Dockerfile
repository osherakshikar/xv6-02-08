FROM ubuntu:16.04

# add from local directory
# ADD ./xv6-11 /xv6-11
RUN apt-get -qq update && \

    apt-get install -y \
                    git \
                    make \
                    gcc-multilib \
                    qemu-system \
                    
    
    &&git clone https://github.com/mit-pdos/xv6-public.git  xv6-02-08 \
    &&chmod +x xv6-02-08/*.pl \
####
#    5 lines for general cleanning, -15% in size  
    &&apt-get purge -qq git \
    &&apt-get autoremove --purge -qq \
    &&apt-get clean -qq &&rm -rf /var/lib/apt/lists/* \
    &&rm -rf /tmp/* /var/tmp/* \
    &&rm -rf /usr/share/man/* /usr/share/doc/*

WORKDIR /xv6-02-08


CMD ["/bin/bash"]

