class UserSerializer < ActiveModel::Serializer
  attributes :id, :uid, :role, :email, :first_name_kanji, :last_name_kanji,
             :first_name_kana, :last_name_kana, :post_code, :prefecture,
             :city_town, :address, :phone, :country_code, :full_name, :full_name_kana, :formatted_address,
             :loyalty_points_balance, :valid_promo_code, :valid_promo_code_till, :referral_status_i18n,
             :discarded_at, :created_at, :updated_at

  def role
    object.roles.first&.name
  end
end
