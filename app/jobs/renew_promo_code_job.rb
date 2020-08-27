class RenewPromoCodeJob < CronJob
  queue_as :default

  # At 22:00 everyday
  self.cron_expression = '0 22 * * *'

  def perform(*args)
    nearly_expire_date = PromotionCode::PROMOTION_VALID_RANGE.ago + 1.day

    User.all.each do |user|
      promo_code = user.promotion_codes.order(created_at: :desc).first
      if promo_code.nearly_expire?(nearly_expire_date)
        renew_promo_code = user.promotion_codes.build
        renew_promo_code.save
      end
    end
  end
end
