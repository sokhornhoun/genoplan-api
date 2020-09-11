require 'swagger_helper'

RSpec.describe 'api/exports', type: :request do
  # Export users
  path '/api/v1/admin/exports/users' do
    get 'Download users as excel file (ADMIN ONLY)' do
      tags 'Exports'
      consumes 'application/json'
      security [Access_token: [], Client: [], Uid: []]
      response '200', 'Success' do xit end
      response '401', 'Access token is missing or invalid' do xit end
      response '500', 'Internal Server Error' do xit end
    end
  end

  # Export products
  path '/api/v1/admin/exports/products' do
    get 'Download products as excel file (ADMIN ONLY)' do
      tags 'Exports'
      consumes 'application/json'
      security [Access_token: [], Client: [], Uid: []]
      response '200', 'Success' do xit end
      response '401', 'Access token is missing or invalid' do xit end
      response '500', 'Internal Server Error' do xit end
    end
  end

  # Export orders
  path '/api/v1/admin/exports/orders' do
    get 'Download orders as excel file (ADMIN ONLY)' do
      tags 'Exports'
      consumes 'application/json'
      security [Access_token: [], Client: [], Uid: []]
      response '200', 'Success' do xit end
      response '401', 'Access token is missing or invalid' do xit end
      response '500', 'Internal Server Error' do xit end
    end
  end

  # Export sales report
  path '/api/v1/admin/exports/sales' do
    get 'Download sales report as excel file (ADMIN ONLY)' do
      tags 'Exports'
      consumes 'application/json'
      security [Access_token: [], Client: [], Uid: []]
      response '200', 'Success' do xit end
      response '401', 'Access token is missing or invalid' do xit end
      response '500', 'Internal Server Error' do xit end
    end
  end
end
