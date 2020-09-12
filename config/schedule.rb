# Use this file to easily define all of your cron jobs.
#
# It's helpful, but not entirely necessary to understand cron before proceeding.
# http://en.wikipedia.org/wiki/Cron

# Example:
#
# set :output, "/path/to/my/cron_log.log"
#
# every 2.hours do
#   command "/usr/bin/some_great_command"
#   runner "MyModel.some_method"
#   rake "some:great:rake:task"
# end
#
# every 4.days do
#   runner "AnotherModel.prune_old_records"
# end

# Learn more: http://github.com/javan/whenever

require File.expand_path(File.dirname(__FILE__) + "/environment")
ENV.each { |k, v| env(k, v) }
set :environment, Rails.env.to_sym
set :output, error: "#{Rails.root}/log/whenever_error.log", standard: "#{Rails.root}/log/whenever.log"

# custom job type to control delayed_job
job_type :minitor_delayed_job, 'cd :path;RAILS_ENV=:environment bin/delayed_job ":task"'

# delayed job start on boot
every 2.minutes do
  minitor_delayed_job "start"
end
