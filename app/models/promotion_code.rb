class PromotionCode < ApplicationRecord
  include PromoCodeGenerator

  PROMOTION_VALID_RANGE = 48.hours
  PROMOTION_REMOVE_RANGE = 3.days
  PROMOTION_FIXED_AMOUNT = 10000

  # payment gateway
  enum promotion_type: {
    fixed: 1,
  }, _prefix: true

  # callbacks
  before_create :generate_unique_code

  # relations
  belongs_to :user

  # validations
  validates :value, numericality: {only_integer: true, greater_than_or_equal_to: 0}

  # scopes
  scope :usable, ->(user_id) { where.not(user_id: user_id).where(created_at: PROMOTION_VALID_RANGE.ago..DateTime.now) }

  def nearly_expired?(date)
    !((created_at.change({ min: 0 }) + PromotionCode::PROMOTION_VALID_RANGE - 1.hour) >= date)
  end

  private

  def generate_unique_code
    self.code ||= self.generate()
  end
end
