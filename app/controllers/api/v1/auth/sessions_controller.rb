class Api::V1::Auth::SessionsController < DeviseTokenAuth::SessionsController
  include JsonRenderable

  protected
  # Render message for successfully Login
  def render_create_success
    render_success_request(
      I18n.t('devise.sessions.signed_in'),
      resource_data(resource_json: @resource.token_validation_response)
    )
  end
  # Render unauthorized for failed Login
  def render_create_error_bad_credentials
    render_unauthorized(I18n.t('devise_token_auth.sessions.bad_credentials'))
  end
end
