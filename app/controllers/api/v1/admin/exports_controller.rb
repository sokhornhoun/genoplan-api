class Api::V1::Admin::ExportsController < ApplicationController
  include ActionView::Rendering

  def users
    # check permission
    authorize(User, :export?)
    users = User.all

    response.headers['Content-Disposition'] = 'attachment'
    render xlsx: "Genoplan-users#{Date.today.to_s}",
          template: 'exports/users',
          locals: {
            users: users
          }
  end

  def products
    # check permission
    authorize(Product, :export?)
    products = Product.all

    response.headers['Content-Disposition'] = 'attachment'
    render xlsx: "Genoplan-products#{Date.today.to_s}",
          template: 'exports/products',
          locals: {
            products: products
          }
  end

  def orders
    # check permission
    authorize(Order, :export?)
    orders = Order.all.includes(:user, :user_ship_address)

    response.headers['Content-Disposition'] = 'attachment'
    render xlsx: "Genoplan-orders#{Date.today.to_s}",
          template: 'exports/orders',
          locals: {
            orders: orders
          }
  end

  private

    def render_to_body(options)
      _render_to_body_with_renderer(options) || super
    end
end
