class Api::V1::ProductsController < ApplicationController
  before_action :set_api_v1_product, only: [:show, :update, :destroy]

  # GET /api/v1/products
  def index
    @api_v1_products = policy_scope(Product)

    render_success_json('成功しました。', getSerialize(@api_v1_products))
  end

  # GET /api/v1/products/1
  def show
    render_success_json('成功しました。', getSerialize(@api_v1_product))
  end

  # POST /api/v1/products
  def create
    # check permission
    authorize(Product)
    @api_v1_product = Product.new(api_v1_product_params)

    if @api_v1_product.save
      render_success_json('作成しました。', getSerialize(@api_v1_product))
    else
      render_error_json('エラーのため、作成できません。', @api_v1_product.errors)
    end
  end

  # PATCH/PUT /api/v1/products/1
  def update
    # check permission
    authorize(@api_v1_product)
    if @api_v1_product.update(api_v1_product_params)
      render_success_json('更新しました。', getSerialize(@api_v1_product))
    else
      render_error_json('エラーのため、更新できません。', @api_v1_product.errors)
    end
  end

  # DELETE /api/v1/products/1
  def destroy
    # check permission
    authorize(@api_v1_product)
    @api_v1_product.destroy
    render_success_json('削除しました。')
  end

  # POST /api/v1/products/1/total_price_details
  def get_total_price_details
    points = params[:points].to_i
    promo_code = params[:promo_code].to_s

    # check user's sufficient points
    if !current_api_v1_user.has_sufficient_loyalty_points?(points)
      render_unprocessable_request('ポイントが足りません。') and return
    end

    if !current_api_v1_user.is_usable_point_unit?(points)
      render_unprocessable_request("ポイントは#{UserLoyaltyPoint::USABLE_UNIT_AMOUNT}単位で入力してください。") and return
    end

    total_price_details = Product.get_total_price_details(
                            user: current_api_v1_user,
                            items: params[:items],
                            promo_code: promo_code,
                            points: points
                          )
    render_success_json('取得しました', total_price_details)
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_api_v1_product
      @api_v1_product = policy_scope(Product).find(params[:id])
    end

    # Only allow a trusted parameter "white list" through.
    def api_v1_product_params
      params.permit(
        :name, :description, :price, :promotionable, :point_usable,
        images_attributes: [
          :id, :_destroy, :file
        ]
      )
    end
end
