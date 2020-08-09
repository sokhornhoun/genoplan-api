class Api::V1::Auth::SessionsController < DeviseTokenAuth::SessionsController
  skip_before_action :authenticate_api_v1_user!, :only => [:new, :create]

  protected

  # Render error
  def render_error(status, message, data = nil)
    render_error_json(message, data, status)
  end

  # Render message for successfully Login
  def render_create_success
    render_success_json(
      I18n.t('devise.sessions.signed_in'),
      resource_data(resource_json: @resource.token_validation_response)
    )
  end

  # Render message for successfully Logout
  def render_destroy_success
    render_success_json(I18n.t('devise.sessions.signed_out'))
  end

  # Render unauthorized for failed Login
  def render_create_error_bad_credentials
    render_unauthorized(I18n.t('devise_token_auth.sessions.bad_credentials'))
  end
end
