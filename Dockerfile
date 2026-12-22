FROM ruby:4.0.10-alpine
WORKDIR /app

COPY zscaler-ca.crt /usr/local/share/ca-certificates/zscaler-ca.crt
RUN cat /usr/local/share/ca-certificates/zscaler-ca.crt >> /etc/ssl/certs/ca-certificates.crt \
    && cat /usr/local/share/ca-certificates/zscaler-ca.crt >> /etc/ssl/cert.pem

RUN apk add --no-cache build-base nodejs npm
RUN apk --no-cache add curl

COPY package.json package-lock.json /app/
RUN npm install

COPY Gemfile* /app/
RUN gem install bundler:1.17.2 && bundle install --jobs=4 --retry=3

COPY . /app

CMD ["bundle", "exec", "middleman", "serve", "--bind-address=0.0.0.0"]
