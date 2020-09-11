class PromotionCodeSerializer < ActiveModel::Serializer
  attributes :id, :user_id, :code, :valid_till, :created_at

  def valid_till
    object.created_at+PromotionCode::PROMOTION_VALID_RANGE
  end
end