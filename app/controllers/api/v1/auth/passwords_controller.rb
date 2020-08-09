class Api::V1::Auth::PasswordsController < DeviseTokenAuth::PasswordsController
  skip_before_action :authenticate_api_v1_user!, :only => [:edit, :create]

  protected

  # Render error
  def render_error(status, message, data = nil)
    render_error_json(message, data, status)
  end

  def render_create_success
    render_success_json(I18n.t('devise_token_auth.passwords.sended', email: @email))
  end

  def render_create_error(errors)
    render_error_json(I18n.t('devise_token_auth.passwords.render_create_error'), errors, :bad_request)
  end

  def render_update_success
    render_success_json(I18n.t('devise_token_auth.passwords.successfully_updated'), resource_data)
  end

  def render_update_error
    render_error_json(I18n.t('devise_token_auth.passwords.render_update_error'), resource_errors[:full_messages], :unprocessable_entity)
  end
end