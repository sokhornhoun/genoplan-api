class CreateMediaFiles < ActiveRecord::Migration[6.0]
  def change
    create_table :media_files do |t|
      t.string :attachable_table_type, limit: 50
      t.integer :attachable_table_id

      t.timestamps
    end

    add_index :media_files, :attachable_table_type
    add_index :media_files, :attachable_table_id
  end
end
