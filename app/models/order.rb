class Order < ApplicationRecord
  include Discard::Model
  include StripeOrder
  include OrderNumberGenerator

  # payment gateway
  enum payment_gateway: {
    none: 0,  # none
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

  # callbacks
  before_validation :generate_order_number, on: :create

  # discard default scope
  default_scope -> { kept }

  # scope
  scope :recently_created, ->  { where(created_at: 15.minutes.ago..DateTime.now) }
  scope :only_paid, ->  { where(payment_state: :paid) }

  # relations
  belongs_to :user
  belongs_to :user_ship_address
  has_many :line_items, dependent: :destroy
  has_many :loyalty_point_transactions, class_name: 'UserLoyaltyPoint', dependent: :destroy

  # validations
  validates :payment_gateway, presence: true
  validates :number, presence: true, uniqueness: {case_sensitive: false}, length: {maximum: 32}
  validates :sub_total, numericality: {greater_than_or_equal_to: 0}, format: { with: /\A\d{1,10}(\.\d{0,2})*\z/ }
  validates :promotion_total, numericality: {greater_than_or_equal_to: 0}, format: { with: /\A\d{1,10}(\.\d{0,2})*\z/ }
  validates :point_total, numericality: {greater_than_or_equal_to: 0}, format: { with: /\A\d{1,10}(\.\d{0,2})*\z/ }
  validates :tax_total, numericality: {greater_than_or_equal_to: 0}, format: { with: /\A\d{1,10}(\.\d{0,2})*\z/ }
  validates :shipment_total, numericality: {greater_than_or_equal_to: 0}, format: { with: /\A\d{1,10}(\.\d{0,2})*\z/ }

  def set_ship_address_form_params(address_params)
    address = UserShipAddress.find_or_initialize_by(
      user_id: user_id,
      first_name_kanji: address_params[:first_name_kanji],
      last_name_kanji: address_params[:last_name_kanji],
      post_code: address_params[:post_code],
      prefecture: address_params[:prefecture],
      city_town: address_params[:city_town],
      address: address_params[:address],
      phone: address_params[:phone],
    )
    address.is_bookmarked = address_params[:is_bookmarked]
    self.user_ship_address = address
  end

  def build_awarded_point_transactions(owner_id, points, awarded_type)
    if points > 0
      point_trans_attributes = {
        user_id: owner_id,
        loyalty_points: points,
        awarded_type: awarded_type
      }
      self.loyalty_point_transactions.build(point_trans_attributes)
    end
  end

  def get_buyer_awarded_points
    points = 0
    line_items.each do |item|
      q = item.quantity - 1
      points += q*1000
    end
    points
  end

  def paid!
    self.payment_state = Order.payment_states[:paid]
    self.completed_at = DateTime.current
    save!
  end

  def pending!
    self.payment_state = Order.payment_states[:pending]
    save!
  end

  def failed!
    self.payment_state = Order.payment_states[:failed]
    save!
  end

  private

  def generate_order_number
    self.number ||= self.generate()
  end
end
