require 'swagger_helper'
RSpec.describe 'api/payments', type: :request do
  # ユーザリストの取得
  path '/api/v1/stripe_fb3e931bd9e7a84354fb/execute_without_payment' do
    post 'Proccess order without payment(Free Buy)' do
      tags 'Payment'
      consumes 'application/json'
      security [Access_token: [], Client: [], Uid: []]
      parameter name: :payments, in: :body, schema: {
        type: :object,
        properties: {
          email: {
            type: :string
          },
          promo_code: {
            type: :string
          },
          points: {
            type: :integer
          },
          items:{
            type: :array,
            items: {
              type: :string
            },
          },
          ship_address: {
            type: :object,
            properties: {
              first_name_kanji: {
                type: :string
              },
              last_name_kanji: {
                type: :string
              },
              post_code: {
                type: :string
              },
              prefecture: {
                type: :string
              },
              city_town: {
                type: :string
              },
              address: {
                type: :string
              },
              phone: {
                type: :string
              }
            }
          }
        }
      }
      response '200', 'Success' do xit end
      response '401', 'Access token is missing or invalid' do xit end
      response '500', 'Internal Server Error' do xit end
    end
  end
end