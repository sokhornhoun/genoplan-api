require 'swagger_helper'

RSpec.describe 'api/products', type: :request do
  # List products
  path '/api/v1/products' do
    get 'List Products' do
      tags 'Products'
      consumes 'application/json'
      security [Access_token: [], Client: [], Uid: []]
      response '200', 'Success' do xit end
      response '401', 'Access token is missing or invalid' do xit end
      response '500', 'Internal Server Error' do xit end
    end
  end

  # Insert product
  path '/api/v1/products' do
    post 'Insert product (ADMIN ONLY)' do
      tags 'Products'
      consumes 'multipart/form-data'
      security [Access_token: [], Client: [], Uid: []]
      parameter name: :product, in: :body, schema: {
        type: :object,
        properties: {
          name: { type: :string },
          description: { type: :string },
          price: { type: :string },
          promotionable: { type: :boolean, default: true },
          point_usable: { type: :boolean, default: true },
          'images_attributes[0][file]': {
            type: :file,
            description: "Product's image"
          },
        },
        required: ['name']
      }
      
      response '200', 'Success' do xit end
      response '401', 'Access token is missing or invalid' do xit end
      response '500', 'Internal Server Error' do xit end
    end
  end

  # Product detail
  path '/api/v1/products/{id}' do
    get 'Product detail' do
      tags 'Products'
      consumes 'application/json'
      security [Access_token: [], Client: [], Uid: []]
      parameter name: :id, in: :path, required: true, type: :integer, description: "The product ID."
      response '200', 'Success' do xit end
      response '401', 'Access token is missing or invalid' do xit end
      response '500', 'Internal Server Error' do xit end
    end
  end

  # Update product
  path '/api/v1/products/{id}' do
    patch 'Update product (ADMIN ONLY)' do
      tags 'Products'
      consumes 'multipart/form-data'
      security [Access_token: [], Client: [], Uid: []]
      parameter name: :id, in: :path, required: true, type: :integer, description: "The product ID."
      parameter name: :product, in: :body, schema: {
        type: :object,
        properties: {
          name: { type: :string },
          description: { type: :string },
          price: { type: :string },
          promotionable: { type: :boolean, default: true },
          point_usable: { type: :boolean, default: true },
          'images_attributes[0][id]': {
            type: :integer,
            description: "Product's ID"
          },
          'images_attributes[0][file]': {
            type: :file,
            default: nil,
            description: "Product's image"
          },
          'images_attributes[0][_destroy]': {
            type: :boolean,
            description: "TRUE to delete Product's image"
          },
        },
        required: ['name']
      }
      response '200', 'Success' do xit end
      response '401', 'Access token is missing or invalid' do xit end
      response '500', 'Internal Server Error' do xit end
    end
  end

  # Delete product
  path '/api/v1/products/{id}' do
    delete 'Delete product (ADMIN ONLY)' do
      tags 'Products'
      consumes 'application/json'
      security [Access_token: [], Client: [], Uid: []]
      parameter name: :id, in: :path, required: true, type: :integer, description: "The product ID."
      response '200', 'Success' do xit end
      response '401', 'Access token is missing or invalid' do xit end
      response '500', 'Internal Server Error' do xit end
    end
  end

  # Check product info
  path '/api/v1/products/get_total_price_details' do
    post 'Get product total price details' do
      tags 'Products'
      consumes 'application/json'
      security [Access_token: [], Client: [], Uid: []]
      parameter name: :product, in: :body, schema: {
        type: :object,
        properties: {
          items: {
            type: :array,
            items: {
              type: :object,
              properties: {
                id: {type: :integer},
                quantity: {type: :integer}
              }
            }
          },
          promo_code: {type: :string},
          points: {type: :integer},
        }
      }
      response '200', 'Success' do xit end
      response '401', 'Access token is missing or invalid' do xit end
      response '500', 'Internal Server Error' do xit end
    end
  end
end
