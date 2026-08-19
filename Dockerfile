# ----- Build -----
FROM docker.io/library/ruby:alpine AS builder

WORKDIR /blog

# Depedencies necessaries for gems
RUN apk add --no-cache \
    build-base git \
    && gem install bundler --no-document

# Copy and install dependencies first for cache
COPY picoBlog/Gemfile picoBlog/Gemfile.lock ./

RUN bundle install --jobs=4 --retry=3

# Copy the rest of the web
COPY picoBlog .

# Build the web
RUN bundle exec jekyll build

# ----- Runtime -----
FROM docker.io/library/nginx:alpine

RUN rm -rf /usr/share/nginx/html/*

COPY --from=builder /blog/_site /usr/share/nginx/html

EXPOSE 80
