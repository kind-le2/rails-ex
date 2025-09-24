FROM ruby:3.2

WORKDIR /app

ENV BUNDLE_PATH=/bundle \
    BUNDLE_BIN=/bundle/bin \
    GEM_HOME=/bundle

RUN apt-get update -qq && apt-get install -y \
    build-essential \
    libpq-dev \
    curl \
    git

RUN curl -fsSL https://deb.nodesource.com/setup_18.x | bash - \
 && apt-get install -y nodejs

RUN corepack enable

COPY ./src/Gemfile ./
COPY ./src/Gemfile.lock ./
RUN bundle install

COPY ./src ./

CMD ["bash"]
