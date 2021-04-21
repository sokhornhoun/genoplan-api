class ReportToAdminMailer < ApplicationMailer
  def payment_completed(user)
    @user = user
    admin_mails = ENV["ADMIN_MAILS"]
    env_title = {
      development: '(開発環境)',
      staging: '(検証環境)',
      production: '',
    }
    mail(to: admin_mails.split(','), subject: "【ジェノプランECサイト#{env_title[Rails.env.to_sym]}】商品購入がありました")
  end
end
