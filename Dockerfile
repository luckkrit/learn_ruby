# Start from the Official Jupyter Foundation
FROM quay.io/jupyter/base-notebook:latest

USER root

# Install Ruby via the official Ubuntu repositories
RUN apt-get update && apt-get install -y \
    ruby-full \
    build-essential \
    libzmq3-dev \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Install the Ruby Kernel
RUN gem install iruby && iruby register --force

USER $NB_UID