class ApplicationController < ActionController::API
  include Pundit
  include JsonRenderable
  include DeviseTokenAuth::Concerns::SetUserByToken
  before_action :configure_permitted_parameters, if: :devise_controller?
  before_action :authenticate_api_v1_user!, unless: :skip_authenticate_user
  before_action :set_app_time

  rescue_from Pundit::NotAuthorizedError do |_exception|
    head :forbidden
  end

  # tax rate
  TAX_RATE = 0.1
  POINT_XCHANGE_RATE = 1.0
  POINT_AWARD_RATE = 0.1

  protected

  # define for pundit user
  def pundit_user
    current_api_v1_user
  end

  # Set true to skip authentication
  def skip_authenticate_user
    false
  end

  # parse boolean
  def parse_boolean(value)
    ActiveRecord::Type::Boolean.new.deserialize(value)
  end

  # active record serializer
  def getSerialize(resource, options={})
    ActiveModelSerializers::SerializableResource.new(resource, options).as_json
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

  # auth permitted parameters
  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [
                                      :email, :password, :password_confirmation,
                                      :first_name_kanji, :last_name_kanji,
                                      :first_name_kana, :last_name_kana,
                                      :prefecture, :city_town, :address,
                                      :post_code, :phone
                                     ])

    devise_parameter_sanitizer.permit(:account_update, keys: [
                                      :email, :password, :password_confirmation,
                                      :first_name_kanji, :last_name_kanji,
                                      :first_name_kana, :last_name_kana,
                                      :prefecture, :city_town, :address,
                                      :post_code, :phone
                                    ])
  end
end
