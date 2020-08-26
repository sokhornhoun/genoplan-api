class User < ApplicationRecord
  devise :database_authenticatable, :validatable, :recoverable, :registerable, :confirmable
  include DeviseTokenAuth::Concerns::User
  include Discard::Model
  include PhoneNumber
  include StripeUser
  include ToCSV
  rolify

  after_discard do
    update_columns(discarded_at_unique: self.id)
  end
  after_undiscard do
    update_columns(discarded_at_unique: 0)
  end

  # callbacks
  before_save :set_counttry_code_from_phone

  # discard default scope
  default_scope -> { kept }

  # scope
  scope :with_roles, ->(roles) { where(roles: {name: roles}) }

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
  validate :check_valid_phone_number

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

  # get full name
  def full_name
    "#{last_name_kanji} #{first_name_kanji}"
  end

  # latest promotion code
  def latest_promo_code
    promotion_codes.last
  end

  # bookmarked ship address
  def bookmarked_ship_address
    ship_addresses.where(is_bookmarked: true).order(updated_at: :desc).first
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

  def token_validation_response
    ActiveModelSerializers::SerializableResource.new(self, {}).as_json
  end

  private

  def set_counttry_code_from_phone
    if phone.present?
      self.country_code = get_country_code_from_phone(phone)
    end
  end

  def check_valid_phone_number
    if phone.present?
      errors.add(:phone, :invalid) if !valid_phone_number?(phone)
    end
  end
end
