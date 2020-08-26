class PromotionCode < ApplicationRecord
  include PromoCodeGenerator

  PROMOTION_VALUE = 1000
  PROMOTION_VALID_RANGE = 1.month

  # callbacks
  before_create :generate_unique_code

  # relations
  belongs_to :user

  # validations
  validates :value, numericality: {only_integer: true, greater_than_or_equal_to: 0}

  # scopes
  scope :usable, ->(user_id) { where.not(user_id: user_id).where(created_at: PROMOTION_VALID_RANGE.ago..DateTime.now) }

  private

  def generate_unique_code
    self.code ||= self.generate()
    self.value = PROMOTION_VALUE
  end
end
