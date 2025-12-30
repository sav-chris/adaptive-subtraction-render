FROM ubuntu:22.04

RUN apt update && apt install -y povray ffmpeg

RUN mkdir -p /root/.povray/3.7
RUN touch /root/.povray/3.7/povray.conf

