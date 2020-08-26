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
          # build award points transactions
          if order.promotion_total > 0
            promo_code = PromotionCode.usable(user).find_by!(code: order_info[:promo_code])
            promo_code_owner = promo_code.user
            if promo_code and promo_code_owner
              # awarded_point = (points*ApplicationController::POINT_AWARD_RATE).ceil
              # order.build_awarded_point_transactions(promo_code_owner.id, awarded_point)
              # promo_code_owner.add_awarded_points(awarded_point)
            end
          end

          # finalize order
          order.paid!
          # send mail
          # UserMailer.payment_completed(user).deliver_later
          # update user's point balance
          user.loyalty_points_balance -= points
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
