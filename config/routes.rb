Rails.application.routes.draw do
  mount Rswag::Ui::Engine => '/swagger'
  mount Rswag::Api::Engine => '/api-docs'
  # For details on the DSL available within this file, see https://guides.rubyonrails.org/routing.html
  root to: 'welcome#index'

  devise_for :users, :skip => [:registrations, :passwords, :sessions, :confirmations]
  namespace :api do
    namespace :v1 do
      mount_devise_token_auth_for 'User', at: 'auth', controllers: {
        registrations: 'api/v1/auth/registrations',
        sessions: 'api/v1/auth/sessions',
        passwords: 'api/v1/auth/passwords',
        confirmations: 'api/v1/auth/confirmations',
      }

      devise_scope :user do
        post '/auth/pre_check', to: "auth/registrations#pre_check"
      end
      
      # User
      get '/user', to: 'users#show'
      get '/user/check_valid_promo_code', to: 'users#check_valid_promo_code'
      get '/user/bookmarked_ship_address', to: 'users#bookmarked_ship_address'
      get '/user/orders', to: 'users#orders'
      get '/users', to: 'users#index'

      # Stripe
      scope "/stripe_fb3e931bd9e7a84354fb", controller: :stripe do
        post :execute_payment
      end
      
      resources :products do
        collection do
          post 'get_total_price_details'
        end
      end

      # Admin
      namespace :admin do
        # Exports
        scope '/exports', controller: :exports, defaults: { format: 'csv' } do
          get :users
          get :products
          get :orders
          get :sales
        end
      end
      # END Admin
    end
  end
end
