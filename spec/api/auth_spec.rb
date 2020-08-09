require 'swagger_helper'

RSpec.describe 'api/auth', type: :request do
  # Login
  path '/api/v1/auth/sign_in' do
    post 'Sign in to account' do
      tags 'Auth'
      consumes 'application/json'
      security [Bearer: []]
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
      security [Bearer: []]
      parameter name: :user, in: :body, schema: {
        type: :object,
        properties: {
          email: { type: :string },
          password: { type: :string },
          password_confirmation: { type: :string },
        },
        required: ['email', 'password', 'password_confirmation']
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
      security [Bearer: []]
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
      security [Bearer: []]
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

  # Delete user
  path '/api/v1/auth' do
    delete 'Delete user info' do
      tags 'Auth'
      consumes 'application/json'
      security [Bearer: []]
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
      security [Bearer: []]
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
      security [Bearer: []]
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
