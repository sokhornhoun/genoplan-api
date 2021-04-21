module StripeOrderable
  extend ActiveSupport::Concern

  included do
    def stripe_execute_payment(user:, order_info:, token:)
      # retrieve stripe customer id
      customer_id = user.retrieve_stripe_customer_id_from_token(token)
      raise 'エラーです' if customer_id.blank?

      # use token to retrieve card
      card_id = user.retrieve_stripe_card_from_token(token)
      raise 'エラーです' if card_id.blank?

      # lock to avoid multiple to ensure with points usage
      user.with_lock do
        # check user's sufficient points
        points =  (order_info[:points]).to_i.abs
        raise 'エラーです' unless user.has_sufficient_loyalty_points?(points)
        raise 'エラーです' unless user.is_usable_point_unit?(points)
        # create new order
        order = Order.new_stripe_order(user, order_info, customer_id, token)

        # check existing contract
        charge = Stripe::Charge.create({
                  amount: order.total.to_i,
                  currency: "JPY",
                  customer: customer_id,
                  description: order.number,
                  source: card_id,
                  receipt_email: user.email
                })

        if charge&.id.present?
          # stripe charge id
          order.charge_id = charge.id
          # buyer awarded points
          buyer_awarded_points = order.get_buyer_awarded_points
          order.build_awarded_point_transactions(user.id, buyer_awarded_points, :purchased)
          # award points from promotion code
          if order.promotion_total > 0
            promo_code = PromotionCode.usable(user.id).find_by!(code: order_info[:promo_code])
            code_owner = promo_code&.user
            promo_code_awarded_points = code_owner&.add_promo_code_awarded_points(promo_code)
            order.build_awarded_point_transactions(code_owner&.id, promo_code_awarded_points, :promoted)
          end
          # finalize order
          order.paid!
          # send mail
          ReportToAdminMailer.payment_completed(user).deliver_later
          # update user's point balance
          user.loyalty_points_balance -= points
          user.loyalty_points_balance += buyer_awarded_points
        else
          raise 'エラーです'
        end

        # unlock
        user.skip_reconfirmation!
        user.save!
      end
      true
    rescue
      order = Order.new_stripe_order(user, order_info, customer_id, token)
      order.error_message = 'Invalid Stripe Operation'
      order.failed!
      false
    end
  end
end
