class CreateOrderRequirements < ActiveRecord::Migration[8.1]
  def change
    create_table :order_requirements do |t|
      t.references :order, null: false, foreign_key: true
      t.text :details

      t.timestamps
    end
  end
end
