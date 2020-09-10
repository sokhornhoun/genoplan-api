class RemovePromoCodeJob < CronJob
  queue_as :default

  # schedule
  self.cron_expression = '0 22 * * *'

  def perform(*args)
    remove_date = PromotionCode::PROMOTION_REMOVE_RANGE.ago

    PromotionCode.where('created_at <= ?', remove_date).delete_all
  end
end
