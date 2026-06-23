class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|

      t.references :buyer,
                   null: false,
                   foreign_key: {
                     to_table: :users
                   }

      t.references :seller,
                   null: false,
                   foreign_key: {
                     to_table: :users
                   }

      t.references :service,
                   null: false,
                   foreign_key: true

      t.decimal :price

      t.integer :status,
                default: 0

      t.timestamps
    end
  end
end