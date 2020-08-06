class ApplicationController < ActionController::API
  include DeviseTokenAuth::Concerns::SetUserByToken
  before_action :authenticate_api_v1_user!, unless: :skip_authenticate_user

  protected

  def skip_authenticate_user
    devise_controller?
  end
end
