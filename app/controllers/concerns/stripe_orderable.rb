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
        raise 'エラーです' unless user.has_sufficient_loyalty_points?(order_info[:points])
        # create new order
        order = Order.new_stripe_order(user.id, order_info, customer_id, token)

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
          # finalize order
          order.paid!
          # update user's point balance
          user.decrement!(:loyalty_points_balance, order_info[:points])
          # send mail
          # UserMailer.payment_completed(user).deliver_later
        else
          raise 'エラーです'
        end

        # unlock
        user.skip_reconfirmation!
        user.save!
      end
      true
    rescue
      order = Order.new_stripe_order(user.id, order_info, customer_id, token)
      order.error_message = 'Invalid Stripe Operation'
      order.failed!
      false
    end
  end
end
