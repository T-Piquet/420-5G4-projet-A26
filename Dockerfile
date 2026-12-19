FROM ubuntu:latest

# Install dependencies
RUN apt update && \
    apt install -y wget git ca-certificates && \
    rm -rf /var/lib/apt/lists/*

# Download and install Hugo (extended edition)
RUN wget -O /tmp/hugo.deb https://github.com/gohugoio/hugo/releases/download/v0.148.1/hugo_extended_0.148.1_linux-amd64.deb && \
    apt-get install -y /tmp/hugo.deb && \
    rm /tmp/hugo.deb

WORKDIR /src

EXPOSE 8080

CMD ["hugo", "serve", "-p", "8080", "--bind", "0.0.0.0"]
