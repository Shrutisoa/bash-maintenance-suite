FROM ubuntu:latest

RUN apt update && apt install -y bash nano cron

WORKDIR /scripts

COPY . /scripts

RUN chmod +x *.sh

CMD ["/bin/bash"]
