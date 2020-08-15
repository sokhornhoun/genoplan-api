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
  validates :post_code, length: { is: 7 }, format: { with: /\A\d*\z/ }
  validates :loyalty_points_balance, numericality: {only_integer: true, greater_than_or_equal_to: 0}
  validates :image, attached: false, content_type: ['image/png', 'image/jpg', 'image/jpeg'], size: {less_than: 2.megabytes}

  # relations
  has_one_attached :image, dependent: :purge_later
  has_many :ship_addresses, class_name: 'UserShipAddress', dependent: :destroy
  has_many :orders, dependent: :destroy
  has_many :promotion_codes, dependent: :destroy
  has_many :loyalty_point_transactions, class_name: 'UserLoyaltyPoint', dependent: :destroy

  # check role
  def isRole?(role)
    has_role? role
  end

  # check sufficient points
  def has_sufficient_loyalty_points?(points)
    points >= 0 && points <= loyalty_points_balance
  end

  # withdrawal
  def withdrawal
    User.transaction{
      self.discard
    }
  end
end
