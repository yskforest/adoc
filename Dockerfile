FROM ubuntu:24.04

RUN apt-get update && apt-get install -y \
    curl wget git zip unzip \
    gpg \
    build-essential cmake \
    python3-dev python3-pip python-is-python3 \
    openjdk-21-jdk \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL https://raw.githubusercontent.com/postmodern/ruby-install/master/scripts/setup.sh | bash && \
    ruby-install ruby --latest

RUN gem install bundler

CMD ["/bin/bash"]
