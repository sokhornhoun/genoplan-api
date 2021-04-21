class Mail::SendGrid
  def initialize(settings)
    @settings = settings
  end

  def settings
    @settings
  end

  def deliver!(mail)
    from = SendGrid::Email.new(email: mail.from.first)
    # to = SendGrid::Email.new(email: mail.to.first)
    subject = mail.subject
    contents = [
      SendGrid::Content.new(type: 'text/plain', value: mail.text_part.body.raw_source),
      SendGrid::Content.new(type: 'text/html', value: mail.html_part.body.raw_source)
    ]
    # sg_mail = SendGrid::Mail.new(from, subject, to, content)
    sg_mail = SendGrid::Mail.new
    sg_mail.from = from
    sg_mail.subject = subject
    personalization = SendGrid::Personalization.new
    mail.to.each do |addr|
      personalization.add_to(SendGrid::Email.new(email: addr))
    end
    
    sg_mail.add_personalization(personalization)
    sg_mail.add_content(contents.first)
    sg_mail.add_content(contents.second)

    sg = SendGrid::API.new(api_key: @settings[:api_key])
    response = sg.client.mail._('send').post(request_body: sg_mail.to_json)
    puts response.status_code
  end
end