class Api::V1::UsersController < ApplicationController
  include Paginatable

  # GET /users
  def index
    # check permission
    authorize(User)
    roles = params[:roles]&.split(',')
    users = User.joins(:roles).with_roles(roles).group('users.id').page(params[:page]).per(15)
    render_success_json('取得できました。', getSerialize(users), resources_with_pagination(users))
  end

  # GET /user
  def show
    render_success_json('取得できました。', getSerialize(current_api_v1_user))
  end

  # GET /user/check_valid_promo_code
  def check_valid_promo_code
    promo_code = params[:code]
    promo_code = PromotionCode.usable(current_api_v1_user.id).find_by(code: promo_code)
    if promo_code
      render_success_json('取得できました。', getSerialize(promo_code))
    else
      render_bad_request('無効な紹介者コードです。')
    end
  end

  # GET /user/ship_address
  def bookmarked_ship_address
    render_success_json('取得できました。', getSerialize(current_api_v1_user.bookmarked_ship_address))
  end

  # GET /user/orders
  def orders
    orders = current_api_v1_user.orders.order(completed_at: :desc).page(params[:page]).per(15)
    render_success_json('取得できました。', getSerialize(orders), resources_with_pagination(orders))
  end
end
