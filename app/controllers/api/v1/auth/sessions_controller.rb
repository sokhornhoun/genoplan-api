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

  # Render bad request for failed Login
  def render_create_error_bad_credentials
    render_bad_request(I18n.t('devise_token_auth.sessions.bad_credentials'))
  end

  def render_create_error_not_confirmed
    render_bad_request(I18n.t('devise_token_auth.sessions.not_confirmed', email: @resource.email))
  end
end
