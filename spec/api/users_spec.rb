require 'swagger_helper'

RSpec.describe 'api/users', type: :request do
  # ユーザリストの取得
  path '/api/v1/users(ADMIN ONLY)' do
    get 'Get user list' do
      tags 'User'
      consumes 'application/json'
      security [Access_token: [], Client: [], Uid: []]
      parameter name: :users, in: :query, schema: {
        type: :object,
        properties: {
          roles: {
            type: :array,
            items: {
              type: :string
            },
            example: ['admin', 'member', 'merchant']
          },
          page: {
            type: :integer,
            example: 1
          }
        },
      }
      response '200', 'Success' do xit end
      response '401', 'Access token is missing or invalid' do xit end
      response '500', 'Internal Server Error' do xit end
    end
  end
  # ログインユーザ情報の取得
  path '/api/v1/user' do
    get 'Get current user' do
      tags 'User'
      consumes 'application/json'
      security [Access_token: [], Client: [], Uid: []]
      response '200', 'Success' do xit end
      response '401', 'Access token is missing or invalid' do xit end
      response '500', 'Internal Server Error' do xit end
    end
  end
  # ログインユーザのプロモコードの取得
  path '/api/v1/user/check_valid_promo_code' do
    get 'Check valid promotion code' do
      tags 'User'
      consumes 'application/json'
      security [Access_token: [], Client: [], Uid: []]
      parameter name: :users, in: :query, schema: {
        type: :object,
        properties: {
          code: {
            type: :string,
            example: ['C123456',]
          },
        },
      }
      response '200', 'Success' do xit end
      response '401', 'Access token is missing or invalid' do xit end
      response '500', 'Internal Server Error' do xit end
    end
  end
  # ログインユーザのオーダーの取得
  path '/api/v1/user/orders' do
    get 'Get current user orders' do
      tags 'User'
      consumes 'application/json'
      security [Access_token: [], Client: [], Uid: []]
      response '200', 'Success' do xit end
      response '401', 'Access token is missing or invalid' do xit end
      response '500', 'Internal Server Error' do xit end
    end
  end
  # ログインユーザの配送先の取得
  path '/api/v1/user/bookmarked_ship_address' do
    get 'Get current user ship address' do
      tags 'User'
      consumes 'application/json'
      security [Access_token: [], Client: [], Uid: []]
      response '200', 'Success' do xit end
      response '401', 'Access token is missing or invalid' do xit end
      response '500', 'Internal Server Error' do xit end
    end
  end
end
