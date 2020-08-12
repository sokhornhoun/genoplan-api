class UserLoyaltyPoint < ApplicationRecord
  include Discard::Model

  # relations
  belongs_to :user
  belongs_to :order

  # validations
  validates :loyalty_points, numericality: {only_integer: true}
  validates :balance, numericality: {only_integer: true, greater_than_or_equal_to: 0}
end
