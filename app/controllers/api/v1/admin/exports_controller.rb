class Api::V1::Admin::ExportsController < ApplicationController
  include ActionView::Rendering
  include ActionController::MimeResponds

  skip_before_action :authenticate_api_v1_user!

  def users
    # check permission
    # authorize(User, :export?)
    users = User.all
    attributes = %w{
      first_name_kanji
      last_name_kanji
      first_name_kana
      last_name_kana
      email
      post_code
      prefecture
      city_town
      address
      phone
      country_code
      loyalty_points_balance
    }

    respond_to do |format|
      format.csv { 
        send_data users.to_csv(attributes), 
        type: 'text/csv',
        filename: "Genoplan-users#{Date.today.to_s}.csv" 
      }
    end
  end

  def products
    # check permission
    # authorize(Product, :export?)
    products = Product.all
    attributes = %w{
      name
      price
      description
    }

    respond_to do |format|
      format.csv { 
        send_data products.to_csv(attributes), 
        type: 'text/csv',
        filename: "Genoplan-products#{Date.today.to_s}.csv" 
      }
    end
  end

  def orders
    # check permission
    # authorize(Order, :export?)
    orders = Order.all.includes(:user, :user_ship_address)
    attributes = %w{
      user_id
      full_name
      number
      email
      sub_total
      promotion_total
      point_total
      tax_total
      shipment_total
      total
      payment_state
      shipment_type
      shipment_state
      charge_id
      customer_id
      payment_gateway
      error_message
      completed_at
      user_ship_address
    }

    respond_to do |format|
      format.csv { 
        send_data orders.to_csv(attributes), 
        type: 'text/csv',
        filename: "Genoplan-orders#{Date.today.to_s}.csv" 
      }
    end
  end

  private

    def render_to_body(options)
      _render_to_body_with_renderer(options) || super
    end
end
