class RenewPromoCodeJob < CronJob
  queue_as :default

  # At 22:00 everyday
  self.cron_expression = '0 * * * *'

  def perform(*args)
    User.all.each do |user|
      now_time = DateTime.current
      promo_code = user.promotion_codes.order(created_at: :desc).first
      
      if !promo_code
        renew_promo_code = user.promotion_codes.build
        renew_promo_code.save
      else
        if promo_code.nearly_expired?(now_time)
          renew_promo_code = user.promotion_codes.build
          renew_promo_code.save
        end
      end
    end
  end
end
