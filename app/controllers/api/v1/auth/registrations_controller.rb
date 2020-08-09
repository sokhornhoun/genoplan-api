class Api::V1::Auth::RegistrationsController < DeviseTokenAuth::RegistrationsController
  skip_before_action :authenticate_api_v1_user!, :only => [:new, :create]

  protected

  # Render error
  def render_error(status, message, data = nil)
    render_error_json(message, data, status)
  end

  # Render singup error
  def render_create_error
    render_unprocessable_request(I18n.t('devise_token_auth.registrations.render_create_error'), resource_errors[:full_messages])
  end

  # Render singup success
  def render_create_success
    render_success_json(I18n.t('devise_token_auth.registrations.render_create_success'), resource_data)
  end

  def render_update_success
    render_success_json(I18n.t('devise_token_auth.registrations.render_update_success'), resource_data)
  end

  def render_update_error
    render_error_json(I18n.t('devise_token_auth.registrations.render_update_error'), resource_errors[:full_messages], :unprocessable_entity)
  end

  def render_destroy_success
    render_success_json(I18n.t('devise_token_auth.registrations.account_with_uid_destroyed', uid: @resource.uid))
  end

  def validate_post_data which, message
    render_error(:unprocessable_entity, message) if which.empty?
  end
end
