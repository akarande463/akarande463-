class CreateParties < ActiveRecord::Migration[8.1]
  def change
    create_table :parties do |t|
      t.string :name
      t.string :party_type
      t.datetime :date
      t.string :location
      t.string :invite_token
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end

    add_index :parties, :invite_token, unique: true
  end
end
