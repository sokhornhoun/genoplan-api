class PromotionCode < ApplicationRecord
  # relations
  belongs_to :user

  # validations
  validates :code, presence: true, uniqueness: true, length: {maximum: 32}
  validates :value, numericality: {only_integer: true, greater_than_or_equal_to: 0}
end
