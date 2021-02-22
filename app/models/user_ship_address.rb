class UserShipAddress < ApplicationRecord
  include Discard::Model

  # relations
  belongs_to :user

  # validation
  validates :first_name_kanji, presence: true, length: { maximum: 8 }
  validates :last_name_kanji, presence: true, length: { maximum: 8 }
  validates :prefecture, presence: true
  validates :city_town, presence: true
  validates :post_code, format: { with: /\A[0-9]{3}[-]?[0-9]{4}\z/ }
  validates :phone, length: { maximum: 20 }, format: { with: /\A[0-9\-+]+\z/ }, allow_nil: true, allow_blank: true

  # get formatted address
  def formatted_address
    "〒#{post_code} #{prefecture} #{city_town} #{address}"
  end
end
