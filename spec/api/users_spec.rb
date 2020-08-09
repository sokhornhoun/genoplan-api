require 'swagger_helper'

RSpec.describe 'api/users', type: :request do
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
end
