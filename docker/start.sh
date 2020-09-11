#!/bin/bash
bundle exec rake db:migrate
bundle exec ./bin/delayed_job start
bundle exec puma
