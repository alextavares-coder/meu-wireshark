FROM ghcr.io/linuxserver/baseimage-kasmvnc:ubuntunoble

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
	echo "wireshark-common wireshark-common/install-setuid boolean true" | debconf-set-selections && \
	apt-get install -y wireshark && \
	apt-get clean && \
	rm -rf /var/lib/apt/lista/*

RUN echo "wireshark" > /defaults/autostart

EXPOSE 3000