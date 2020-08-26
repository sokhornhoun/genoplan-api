class Product < ApplicationRecord
  include Discard::Model
  include ProductPrice
  include ToCSV

  # discard default scope
  default_scope -> { kept }

  # relations
  has_many :images, as: :attachable_table, dependent: :destroy, class_name: 'MediaFile'
  has_many :line_items, dependent: :destroy
  has_many :orders, through: :line_items

  # validation
  validates :name, presence: true
  validates :price, numericality: {greater_than_or_equal_to: 0}, format: { with: /\A\d{1,10}(\.\d{0,2})*\z/ }

  # accepts nested attributes
  accepts_nested_attributes_for :images, allow_destroy: true, reject_if: proc { |att| att['file'].blank? }

  def get_price(quantity)
    quantity > 0 ? (price * quantity) : 0
  end
end
