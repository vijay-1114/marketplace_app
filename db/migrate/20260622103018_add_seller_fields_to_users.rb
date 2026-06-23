class AddSellerFieldsToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :bio, :text
    add_column :users, :skills, :text
    add_column :users, :country, :string
  end
end
