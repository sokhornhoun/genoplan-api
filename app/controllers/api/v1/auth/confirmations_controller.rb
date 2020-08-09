class Api::V1::Auth::ConfirmationsController < DeviseTokenAuth::ConfirmationsController
  skip_before_action :authenticate_api_v1_user!, :only => [:new, :show, :create]

  protected

  # Render error
  def render_error(status, message, data = nil)
    render_error_json(message, data, status)
  end

  def render_create_success
    render_success_json(I18n.t('devise_token_auth.confirmations.resended', email: @email))
  end
end