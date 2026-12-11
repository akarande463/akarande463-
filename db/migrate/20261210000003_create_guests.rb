class CreateGuests < ActiveRecord::Migration[8.1]
  def change
    create_table :guests do |t|
      t.string :name
      t.string :rsvp_status
      t.references :party, null: false, foreign_key: true

      t.timestamps
    end
  end
end
