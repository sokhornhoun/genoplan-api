class CreateUserLoyaltyPoints < ActiveRecord::Migration[6.0]
  def change
    create_table :user_loyalty_points do |t|

      t.timestamps
    end
  end
end
