class Order < ApplicationRecord
  include Discard::Model

  # payment gateway
  enum payment_gateway: {
    stripe: 1,  # stripe
  }, _prefix: true

  # payment status
  enum payment_state: {
    pending: 0,
    failed: 1,
    paid: 2,
  }, _prefix: true

  # shipment type
  enum shipment_type: {
    free: 0,
  }, _prefix: true

  # discard default scope
  default_scope -> { kept }

  # relations
  belongs_to :user
  belongs_to :user_ship_address
  has_many :line_items, dependent: :destroy
  has_many :loyalty_point_transactions, class_name: 'UserLoyaltyPoint', dependent: :destroy

  # validations
  validates :token, presence: true
  validates :number, presence: true, uniqueness: true, length: {maximum: 32}
  validates :price_total, numericality: {greater_than_or_equal_to: 0}, format: { with: /\A\d{1,10}(\.\d{0,2})*\z/ }
  validates :promotion_total, numericality: {greater_than_or_equal_to: 0}, format: { with: /\A\d{1,10}(\.\d{0,2})*\z/ }
  validates :tax_total, numericality: {greater_than_or_equal_to: 0}, format: { with: /\A\d{1,10}(\.\d{0,2})*\z/ }
  validates :shipment_total, numericality: {greater_than_or_equal_to: 0}, format: { with: /\A\d{1,10}(\.\d{0,2})*\z/ }
end
