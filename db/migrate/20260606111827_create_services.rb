class CreateServices < ActiveRecord::Migration[8.1]
  def change
    create_table :services do |t|
      t.string :title
      t.text :description
      t.decimal :price
      t.integer :delivery_days
      t.string :category
      t.integer :status
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
