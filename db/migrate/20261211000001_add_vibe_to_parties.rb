class AddVibeToParties < ActiveRecord::Migration[8.1]
  def change
    add_column :parties, :vibe, :string
  end
end
