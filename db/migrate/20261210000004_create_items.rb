class CreateItems < ActiveRecord::Migration[8.1]
  def change
    create_table :items do |t|
      t.string :name
      t.string :category
      t.references :party, null: false, foreign_key: true
      t.references :guest, null: true, foreign_key: true

      t.timestamps
    end
  end
end
