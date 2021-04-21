class Api::V1::StripeController < ApplicationController
  include StripeOrderable

  before_action :set_info, only: [:execute_payment, :execute_without_payment]

  # STRIPEの決済実行
  def execute_payment
    if stripe_execute_payment(user: current_api_v1_user, order_info: @order_info, token: params[:token])
      render_success_json('正常に決済が実行されました。')
    else
      render_unprocessable_request('エラーのため、決済実行が失敗しました。')
    end
  end

  # STRIPEなしの決済実行
  def execute_without_payment
    user = current_api_v1_user
    # lock to avoid multiple to ensure with points usage
    user.with_lock do
      # check user's sufficient points
      points =  (@order_info[:points]).to_i.abs
      raise 'エラーです' unless user.has_sufficient_loyalty_points?(points)
      raise 'エラーです' unless user.is_usable_point_unit?(points)
      # create new order
      order = Order.new_stripe_order(user, @order_info, nil, '')
      order.payment_gateway = Order.payment_gateways[:none]
      # this is for Total=0(Free Buy) only
      raise 'エラーです' unless (order.total.to_i == 0)

      # buyer awarded points
      buyer_awarded_points = order.get_buyer_awarded_points
      order.build_awarded_point_transactions(user.id, buyer_awarded_points, :purchased)
      # award points from promotion code
      if order.promotion_total > 0
        promo_code = PromotionCode.usable(user.id).find_by!(code: @order_info[:promo_code])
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

      # unlock
      user.skip_reconfirmation!
      user.save!
    end
    render_success_json('正常に決済が実行されました。')
  rescue
    render_unprocessable_request('エラーのため、決済実行が失敗しました。')
  end

  private

  def set_info
    items = params[:items]
    @order_info = {
      items: items || {},
      promo_code: params[:promo_code],
      points: params[:points].to_i,
      email: params[:email],
      ship_address: params[:ship_address] || {}
    }
  end
end
