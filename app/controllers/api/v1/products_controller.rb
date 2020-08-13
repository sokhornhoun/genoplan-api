class Api::V1::ProductsController < ApplicationController
  before_action :set_api_v1_product, only: [:show, :update, :destroy]

  # GET /api/v1/products
  def index
    @api_v1_products = Product.all

    render_success_json('Success', getSerialize(@api_v1_products))
  end

  # GET /api/v1/products/1
  def show
    render_success_json('Success', getSerialize(@api_v1_product))
  end

  # POST /api/v1/products
  def create
    @api_v1_product = Product.new(api_v1_product_params)

    if @api_v1_product.save
      render_success_json('Success', getSerialize(@api_v1_product))
    else
      render_error_json('Error', @api_v1_product.errors)
    end
  end

  # PATCH/PUT /api/v1/products/1
  def update
    if @api_v1_product.update(api_v1_product_params)
      render_success_json('Success', getSerialize(@api_v1_product))
    else
      render_error_json('Error', @api_v1_product.errors)
    end
  end

  # DELETE /api/v1/products/1
  def destroy
    @api_v1_product.destroy
    render_success_json('Success')
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_api_v1_product
      @api_v1_product = Product.find(params[:id])
    end

    # Only allow a trusted parameter "white list" through.
    def api_v1_product_params
      params.permit(:name, :description, :price, :promotionable, :point_usable)
    end
end
