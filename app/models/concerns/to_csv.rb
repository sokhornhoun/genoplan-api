require 'csv'

module ToCSV
  extend ActiveSupport::Concern

  included do
    def self.to_csv(attributes)
      return unless number
      
      CSV.generate(headers: true) do |csv|
        csv << attributes.map{ |attr| self.human_attribute_name(attr) }

        all.each do |item|
          csv << attributes.map{ |attr| item.send(attr) }
        end
      end
    end
  end
end
