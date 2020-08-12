class LineItem < ApplicationRecord
  include Discard::Model

  # discard default scope
  default_scope -> { kept }

  # relations
  belongs_to :order
  belongs_to :product

  # validations
  validates :quantity, numericality: {only_integer: true, greater_than: 0}
  validates :price, numericality: {greater_than_or_equal_to: 0}, format: { with: /\A\d{1,10}(\.\d{0,2})*\z/ }
  validates :promotion, numericality: {greater_than_or_equal_to: 0}, format: { with: /\A\d{1,10}(\.\d{0,2})*\z/ }
  validates :tax, numericality: {greater_than_or_equal_to: 0}, format: { with: /\A\d{1,10}(\.\d{0,2})*\z/ }
end
