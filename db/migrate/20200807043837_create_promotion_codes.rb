class CreatePromotionCodes < ActiveRecord::Migration[6.0]
  def change
    create_table :promotion_codes do |t|

      t.timestamps
    end
  end
end
