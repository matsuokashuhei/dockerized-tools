# syntax=docker/dockerfile:1
FROM ruby

WORKDIR /app

RUN <<EOT
apt-get update
apt-get install -y --no-install-recommends nodejs npm
rm -rf /var/lib/apt/lists/*
EOT

RUN gem install cocoapods

RUN adduser --disabled-password --gecos "" cocoapods
USER cocoapods

RUN pod setup
