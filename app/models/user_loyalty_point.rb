class UserLoyaltyPoint < ApplicationRecord
  include Discard::Model
  USABLE_UNIT_AMOUNT = 1

  # payment gateway
  enum awarded_type: {
    used: 1,  # 使った
    promoted: 2, # 紹介者コードが使われた
    purchased: 3, # 商品購入
  }, _prefix: true

  # relations
  belongs_to :user
  belongs_to :order

  # validations
  validates :loyalty_points, numericality: {only_integer: true}
end
