require 'swagger_helper'

RSpec.describe 'api/auth', type: :request do
  # Login
  path '/api/v1/auth/sign_in' do
    post 'Sign in to account' do
      tags 'Auth'
      consumes 'application/json'
      security []
      parameter name: :user, in: :body, schema: {
        type: :object,
        properties: {
          email: { type: :string },
          password: { type: :string },
        },
        required: ['email', 'password']
      }
      response '200', 'Success' do xit end
      response '401', 'Access token is missing or invalid' do xit end
      response '500', 'Internal Server Error' do xit end
    end
  end
  
  # Register
  path '/api/v1/auth' do
    post 'Sign up new account' do
      tags 'Auth'
      consumes 'application/json'
      security []
      parameter name: :user, in: :body, schema: {
        type: :object,
        properties: {
          email: { type: :string },
          password: { type: :string },
          password_confirmation: { type: :string },
          first_name_kanji: { type: :string },
          last_name_kanji: { type: :string },
          first_name_kana: { type: :string },
          last_name_kana: { type: :string },
          prefecture: { type: :string },
          city_town: { type: :string },
          address: { type: :string },
          post_code: { type: :string },
          phone: { type: :string },
        },
        required: ['email', 'password', 'password_confirmation', 'first_name_kanji', 'last_name_kanji', 'first_name_kana', 'last_name_kana', 'prefecture', 'city_town', 'post_code']
      }
      response '200', 'Success' do xit end
      response '401', 'Access token is missing or invalid' do xit end
      response '500', 'Internal Server Error' do xit end
    end
  end

  # Pre-Check
  path '/api/v1/auth/pre_check' do
    post 'Check Sign up new account' do
      tags 'Auth'
      consumes 'application/json'
      security []
      parameter name: :user, in: :body, schema: {
        type: :object,
        properties: {
          email: { type: :string },
          password: { type: :string },
          password_confirmation: { type: :string },
          first_name_kanji: { type: :string },
          last_name_kanji: { type: :string },
          first_name_kana: { type: :string },
          last_name_kana: { type: :string },
          prefecture: { type: :string },
          city_town: { type: :string },
          address: { type: :string },
          post_code: { type: :string },
          phone: { type: :string },
        },
        required: ['email', 'password', 'password_confirmation', 'first_name_kanji', 'last_name_kanji', 'first_name_kana', 'last_name_kana', 'prefecture', 'city_town', 'post_code']
      }
      response '200', 'Success' do xit end
      response '401', 'Access token is missing or invalid' do xit end
      response '500', 'Internal Server Error' do xit end
    end
  end
  
  # Logout
  path '/api/v1/auth/sign_out' do
    delete 'Sign out from current session' do
      tags 'Auth'
      consumes 'application/json'
      security [Access_token: [], Client: [], Uid: []]
      response '200', 'Success' do xit end
      response '401', 'Access token is missing or invalid' do xit end
      response '500', 'Internal Server Error' do xit end
    end
  end
  
  # Update user info
  path '/api/v1/auth' do
    patch 'Update user info' do
      tags 'Auth'
      consumes 'application/json'
      security [Access_token: [], Client: [], Uid: []]
      parameter name: :user, in: :body, schema: {
        type: :object,
        properties: {
          email: { type: :string },
          current_password: { type: :string },
          password: { type: :string },
          password_confirmation: { type: :string },
          first_name_kanji: { type: :string },
          last_name_kanji: { type: :string },
          first_name_kana: { type: :string },
          last_name_kana: { type: :string },
          prefecture: { type: :string },
          city_town: { type: :string },
          address: { type: :string },
          post_code: { type: :string },
          phone: { type: :string },
        }
      }
      response '200', 'Success' do xit end
      response '401', 'Access token is missing or invalid' do xit end
      response '500', 'Internal Server Error' do xit end
    end
  end

  # Delete user
  path '/api/v1/auth' do
    delete 'Delete user info' do
      tags 'Auth'
      consumes 'application/json'
      security [Access_token: [], Client: [], Uid: []]
      response '200', 'Success' do xit end
      response '401', 'Access token is missing or invalid' do xit end
      response '500', 'Internal Server Error' do xit end
    end
  end

  # Reset user's password
  path '/api/v1/auth/password' do
    post 'Reset user password' do
      tags 'Auth'
      consumes 'application/json'
      security []
      parameter name: :user, in: :body, schema: {
        type: :object,
        properties: {
          email: { type: :string },
        },
        required: ['email']
      }
      response '200', 'Success' do xit end
      response '401', 'Access token is missing or invalid' do xit end
      response '500', 'Internal Server Error' do xit end
    end
  end

  # Update user's password
  path '/api/v1/auth/password' do
    patch 'Update user password' do
      tags 'Auth'
      consumes 'application/json'
      security [Access_token: [], Client: [], Uid: []]
      parameter name: :user, in: :body, schema: {
        type: :object,
        properties: {
          password: { type: :string },
          password_confirmation: { type: :string },
        },
        required: ['password', 'password_confirmation']
      }
      response '200', 'Success' do xit end
      response '401', 'Access token is missing or invalid' do xit end
      response '500', 'Internal Server Error' do xit end
    end
  end
end
