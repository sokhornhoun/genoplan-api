#!/bin/bash
bundle exec rake db:migrate
bundle exec whenever --update-crontab
bundle exec cron
bundle exec ./bin/delayed_job start
bundle exec puma