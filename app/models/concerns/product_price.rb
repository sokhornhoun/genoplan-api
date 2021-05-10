module ProductPrice
  extend ActiveSupport::Concern

  included do
    def self.get_total_price_details(user:, items:, promo_code:, points:)
      sub_total = 0
      quantity = 0
      items.each do |it|
        item = Product.find(it[:id].to_i)
        if item
          sub_total += item.get_price(it[:quantity].to_i)
          quantity += it[:quantity].to_i
        end
      end
      sub_total = sub_total.to_i
      point_total = (points*ApplicationController::POINT_XCHANGE_RATE).round(half: :down)
      promotion_total = 0
      if promo_code.present?
        promotion = PromotionCode.usable(user.id).find_by!(code: promo_code)
        if promotion.promotion_type_fixed?
          items.each do |it|
            promotion_total += PromotionCode::PROMOTION_FIXED_AMOUNT*it[:quantity].to_i
          end
        end
      end
      sub_total_with_discount = (sub_total - point_total - promotion_total).round(half: :down)
      sub_total_with_discount = 0 if sub_total_with_discount < 0
      tax_total = ((sub_total_with_discount/(1+ApplicationController::TAX_RATE))*ApplicationController::TAX_RATE).round(half: :down)
      {
        sub_total: sub_total,
        point_total: point_total,
        promotion_total: promotion_total,
        tax_total: tax_total,
        total: sub_total_with_discount,
        quantity: quantity,
      }
    end
  end
end