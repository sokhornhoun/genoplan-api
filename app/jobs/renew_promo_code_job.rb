class RenewPromoCodeJob < CronJob
  queue_as :default

  # At 22:00 everyday
  self.cron_expression = '0 * * * *'

  def perform(*args)
    nearly_expire_range = PromotionCode::PROMOTION_VALID_RANGE - 1.hour

    User.all.each do |user|
      promo_code = user.promotion_codes.order(created_at: :desc).first
      
      if !promo_code
        renew_promo_code = user.promotion_codes.build
        renew_promo_code.save
      else
        nearly_expire_date = promo_code.created_at + nearly_expire_range
        if promo_code.expired?(nearly_expire_date)
          renew_promo_code = user.promotion_codes.build
          renew_promo_code.save
        end
      end
    end
  end
end
