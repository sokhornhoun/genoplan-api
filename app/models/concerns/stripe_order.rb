module StripeOrder
  extend ActiveSupport::Concern

  included do
    def self.new_stripe_order(user, order_info, customer_id, token)
      order = Order.new
      order.user_id = user.id
      order.token = token
      order.customer_id = customer_id
      order.payment_gateway = Order.payment_gateways[:stripe]
      order.email = order_info[:email]
      # find existing address for shipment or initialize a new one
      order.set_ship_address_form_params(order_info[:ship_address])
      # total price
      total_price_details = Product.get_total_price_details(
        user: user,
        items: order_info[:items],
        promo_code: order_info[:promo_code],
        points: order_info[:points]
      )
      order.sub_total = total_price_details[:sub_total]
      order.promotion_total = total_price_details[:promotion_total]
      order.point_total = total_price_details[:point_total]
      order.tax_total = total_price_details[:tax_total]
      order.total = total_price_details[:total]
      order.quantity = total_price_details[:quantity]
      # product line items
      order_info[:items].each do |item|
        product = Product.find(item[:id])
        item_attr = {
          product_id: product.id,
          quantity: item[:quantity],
          price: product.price,
        }
        order.line_items.build(item_attr)
      end
      # build used points transactions
      if order_info[:points] > 0
        order.build_awarded_point_transactions(user.id, order_info[:points], :used)
      end

      order
    end
  end
end
