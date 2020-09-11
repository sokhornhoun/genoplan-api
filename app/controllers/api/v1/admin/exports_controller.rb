require 'csv'

class Api::V1::Admin::ExportsController < ApplicationController
  include ActionView::Helpers::NumberHelper

  def users
    # check permission
    authorize(User, :export?)
    users = User.all

    csv_data = CSV.generate(headers: true) do |csv|
      csv << user_csv_attributes.map { |attr| User.human_attribute_name(attr) }

      users.each do |user|
        csv << user_csv_attributes.map { |attr| user.send(attr) }
      end
    end

    render_csv(csv_data, "Genoplan-users#{Date.today.to_s}.csv")
  end

  def products
    # check permission
    authorize(Product, :export?)
    products = Product.all
    
    csv_data = CSV.generate(headers: true) do |csv|
      csv << product_csv_attributes.map { |attr| Product.human_attribute_name(attr) }

      products.each do |product|
        csv << product_csv_attributes.map do |attr| 
          ret = product.send(attr)
          ret = number_to_currency(ret) if attr == 'price'

          ret
        end
      end
    end

    render_csv(csv_data, "Genoplan-products#{Date.today.to_s}.csv")
  end

  def orders
    # check permission
    authorize(Order, :export?)
    orders = Order.all.includes(:user, :user_ship_address)
    number_attributes = ['sub_total', 'promotion_total', 'point_total', 'tax_total', 'shipment_total', 'total']

    csv_data = CSV.generate(headers: true) do |csv|
      csv << order_csv_attributes.map { |attr| Order.human_attribute_name(attr) }

      orders.each do |order|
        csv << order_csv_attributes.map do |attr|
          if attr == 'full_name'
            ret = order.user.full_name
          elsif attr == 'user_ship_address'
            ret = order.user_ship_address.formatted_address
          else
            ret = order.send(attr)
            ret = number_with_delimiter(ret) if number_attributes.include?(attr)
          end

          ret
        end
      end
    end

    render_csv(csv_data, "Genoplan-orders#{Date.today.to_s}.csv")
  end

  def sales
    # check permission
    authorize(Order, :export?)
    orders = Order.all.includes(:user, :user_ship_address)
    number_attributes = ['sub_total', 'promotion_total', 'point_total', 'tax_total', 'shipment_total', 'total']

    csv_data = CSV.generate(headers: true) do |csv|
      csv << order_csv_attributes.map { |attr| Order.human_attribute_name(attr) }

      orders.each do |order|
        csv << order_csv_attributes.map do |attr|
          if attr == 'full_name'
            ret = order.user.full_name
          elsif attr == 'user_ship_address'
            ret = order.user_ship_address.formatted_address
          else
            ret = order.send(attr)
            ret = number_with_delimiter(ret) if number_attributes.include?(attr)
          end

          ret
        end
      end
    end

    render_csv(csv_data, "Genoplan-sales#{Date.today.to_s}.csv")
  end

  private

    # Render CSV data
    def render_csv(data, filename)
      send_data data, type: 'text/csv', filename: filename
    end

    # User attributes
    def user_csv_attributes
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
    end

    # Product attributes
    def product_csv_attributes
      attributes = %w{
        name
        price
        description
      }
    end

    # Order attributes
    def order_csv_attributes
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
    end
end
