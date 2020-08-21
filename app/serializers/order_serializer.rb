class OrderSerializer < ActiveModel::Serializer
  attributes :id, :user_id, :number, :email,
             :sub_total, :promotion_total, :point_total,
             :tax_total, :shipment_total, :total,
             :payment_state, :shipment_type, :payment_gateway,
             :completed_at, :created_at, :updated_at

  def sub_total
    object.sub_total.to_i
  end

  def promotion_total
    object.promotion_total.to_i
  end

  def point_total
    object.point_total.to_i
  end

  def tax_total
    object.tax_total.to_i
  end

  def shipment_total
    object.shipment_total.to_i
  end

  def total
    object.total.to_i
  end
end