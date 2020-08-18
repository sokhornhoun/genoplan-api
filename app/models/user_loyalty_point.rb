class UserLoyaltyPoint < ApplicationRecord
  include Discard::Model

  # relations
  belongs_to :user
  belongs_to :order

  # validations
  validates :loyalty_points, numericality: {only_integer: true}
end
