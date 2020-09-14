class User < ApplicationRecord
  devise :database_authenticatable, :validatable, :recoverable, :registerable, :confirmable
  include DeviseTokenAuth::Concerns::User
  include Discard::Model
  include PhoneNumber
  include StripeUser
  rolify :before_add => :before_add_method

  after_discard do
    update_columns(discarded_at_unique: self.id)
  end
  after_undiscard do
    update_columns(discarded_at_unique: 0)
  end

  # payment gateway
  enum referral_status: {
    copper: 1,  # 銅
    platinum: 2, # プラチナ
    diamond: 3, # ダイヤ
  }, _prefix: true

  # callbacks
  before_create :build_promotion_code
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
  validates :post_code, length: { is: 8 }, format: { with: /\A[0-9]{3}-[0-9]{4}\z/ }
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

  # get full name kana
  def full_name_kana
    "#{last_name_kana} #{first_name_kana}"
  end

  # get formatted address
  def formatted_address
    "〒#{post_code} #{prefecture} #{city_town} #{address}"
  end

  # latest promotion code
  def valid_promo_code
    pc = promotion_codes.where(created_at: PromotionCode::PROMOTION_VALID_RANGE.ago..DateTime.now)
                        .order(created_at: :asc).first
    pc&.code if can_share_promo_code?
  end

  def valid_promo_code_till
    pc = promotion_codes.where(created_at: PromotionCode::PROMOTION_VALID_RANGE.ago..DateTime.now)
                        .order(created_at: :asc).first
    I18n.l((pc.created_at+PromotionCode::PROMOTION_VALID_RANGE), format: :polite) if (pc and can_share_promo_code?)
  end

  # can share promotion code?
  def can_share_promo_code?
    orders.only_paid.count > 0
  end

  # bookmarked ship address
  def bookmarked_ship_address
    ship_addresses.where(is_bookmarked: true).order(updated_at: :desc).first
  end

  # check sufficient points
  def has_sufficient_loyalty_points?(points)
    points >= 0 && points <= loyalty_points_balance
  end

  def is_usable_point_unit?(points)
    (points%UserLoyaltyPoint::USABLE_UNIT_AMOUNT == 0)
  end

  # upgrade to merchant
  def upgrade_to_merchant
    self.with_lock do
      if self.has_role? :member
        self.remove_role :member
        self.add_role :merchant
      end
      save!
    end
  end

  # 紹介ポイント付与
  def add_promo_code_awarded_points(promo_code)
    points = 0
    self.with_lock do
      # referred count increment
      promo_code.increment!(:count)
      # award points
      cnt = self.get_referred_count
      if cnt >= 1 and cnt < 10
        points = 1000
        self.referral_status = :copper
      elsif cnt >= 10 and cnt < 99
        points = 2000
        self.referral_status = :platinum
      elsif cnt >= 100
        points = 3000
        self.referral_status = :diamond
      end
      self.loyalty_points_balance += points
      save!
    end
    points
  end

  # get total referral count
  def get_referred_count
    promotion_codes.sum(:count)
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

  def before_add_method(role)
    if role.name.to_sym == :merchant and self.merchant_id.blank?
      self.merchant_id = loop do
        uq_id = "M#{SecureRandom.hex(4)}"
        break uq_id unless self.class.with_discarded.exists?(merchant_id: uq_id)
      end
      self.upgrated_to_merchant_at = DateTime.current
    end
  end

  def build_promotion_code
    self.promotion_codes.build
  end
end
