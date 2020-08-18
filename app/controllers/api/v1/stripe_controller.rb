class Api::V1::StripeController < ApplicationController
  include StripeOrderable

  before_action :set_info, only: [:execute_payment]

  # 決済実行
  def execute_payment
    if stripe_execute_payment(user: current_api_v1_user, order_info: @order_info, token: params[:token])
      render_success_json('正常に決済が実行されました。')
    else
      render_unprocessable_request('エラーのため、決済実行が失敗しました。')
    end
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
