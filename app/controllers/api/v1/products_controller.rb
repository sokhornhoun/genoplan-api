class Api::V1::ProductsController < ApplicationController
  before_action :set_api_v1_product, only: [:show, :update, :destroy, :check_info]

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

  # GET /api/v1/products/check_info/1
  def check_info
    amount = params[:amount].to_i
    points = params[:points].to_i
    price = @api_v1_product.price.to_i
    sub_total = amount * price
    discount = 0
    
    # validation params
    return render_error_json('Invalid amount') if amount < 0
    return render_error_json('Invalid points') if points < 0

    # promotion code
    if params[:promo_code]
      return render_error_json('Not support promotion code') if !@api_v1_product.promotionable

      promotion_code = PromotionCode.find_by(user_id: current_api_v1_user.id, code: params[:promo_code])
      return render_error_json('Invalid promotion code') if !promotion_code

      discount += promotion_code.value.to_i
    end

    # points
    if params[:points]
      return render_error_json('Not support points') if !@api_v1_product.point_usable
      return render_error_json('Not enought points') if current_api_v1_user.loyalty_points_balance < points

      discount += points
    end

    # VAT 10%
    total = sub_total - discount
    vat = total * 10 / 100
    total += vat

    render_success_json('Success', {
      id: @api_v1_product.id,
      amount: amount,
      price: price,
      points: points,
      discount: discount,
      sub_total: sub_total,
      vat: vat,
      total: total
    })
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
