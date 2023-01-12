FROM ruby:2.7.0

ENV APP_HOME /genoplan_api

## run update and install ssl
RUN \
    apt-get update -qq && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y apt-transport-https

## install yarn
RUN curl -sS https://dl.yarnpkg.com/debian/pubkey.gpg | apt-key add -
RUN echo "deb https://dl.yarnpkg.com/debian/ stable main" | tee /etc/apt/sources.list.d/yarn.list
## install nodejs
RUN curl -sL https://deb.nodesource.com/setup_12.x | bash -

RUN \
    apt-get update -qq && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y build-essential default-mysql-client nodejs yarn cron shared-mime-info && \
    apt-get clean && rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

WORKDIR /tmp/genoplan_api
ADD Gemfile Gemfile
ADD Gemfile.lock Gemfile.lock
RUN bundle install --jobs 3 --without development test

RUN mkdir -p $APP_HOME
WORKDIR $APP_HOME
ADD . $APP_HOME

ENTRYPOINT ["sh", "./docker/start.sh"]