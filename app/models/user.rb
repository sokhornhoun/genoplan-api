class User < ApplicationRecord
  devise :database_authenticatable, :validatable, :recoverable, :registerable, :confirmable
  include DeviseTokenAuth::Concerns::User
  include Discard::Model
  rolify

  after_discard do
    update_columns(discarded_at_unique: self.id)
  end
  after_undiscard do
    update_columns(discarded_at_unique: 0)
  end

  # discard default scope
  default_scope -> { kept }

  # validation
  validates :first_name_kanji, presence: true, length: { maximum: 8 }
  validates :last_name_kanji, presence: true, length: { maximum: 8 }
  validates :first_name_kana, presence: true, length: { maximum: 16 }
  validates :last_name_kana, presence: true, length: { maximum: 16 }
  validates :prefecture, presence: true
  validates :city_town, presence: true
  validates :post_code, presence: true, length: { is: 7 }, format: { with: /\A\d+\z/ }

  # withdrawal
  def withdrawal
    User.transaction{
      self.discard
    }
  end
end
