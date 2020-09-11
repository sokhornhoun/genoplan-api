class ApplicationMailer < ActionMailer::Base
  default from: ENV.fetch('SMTP_DEFAULT_MAIL'){ "support@myapp.com" }
  layout 'mailer'
end
