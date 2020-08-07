class ApplicationController < ActionController::API
  include JsonRenderable
  include DeviseTokenAuth::Concerns::SetUserByToken
  before_action :authenticate_api_v1_user!, unless: :skip_authenticate_user
  before_action :set_app_time

  protected

  # Set true to skip authentication
  def skip_authenticate_user
    devise_controller?
  end

  # Set time for application
  def set_app_time
    @APP_DB_CURRENT_TIME = DateTime.current.strftime('%Y-%m-%d %H:%M:%S')
    @APP_DB_SEARCH_TIME = DateTime.current.strftime('%Y-%m-%d %H:%M:00')
    @APP_TODAY_DATE = DateTime.current.strftime('%Y-%m-%d 00:00:00')
  end

  # Render unauthorized
  def render_authenticate_error
    render_unauthorized(I18n.t('devise.failure.unauthenticated'))
  end
end
