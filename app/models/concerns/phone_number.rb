module PhoneNumber
  extend ActiveSupport::Concern

  included do
    def get_country_code_from_phone(number)
      return unless number
      Rails.configuration.phone_available_countries.each do |country_code|
        if TelephoneNumber.valid?(number, country_code, [:mobile])
          phone_object = TelephoneNumber.parse(number, country_code)
          return phone_object&.country&.country_code
        end
      end
    end

    def valid_phone_number?(number)
      !Rails.configuration.phone_available_countries.none?{ |code| TelephoneNumber.valid?(number, code, [:mobile]) }
    end
  end
end