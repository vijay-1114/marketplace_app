class User < ApplicationRecord
  enum :role, {
    buyer: 0,
    seller: 1,
    admin: 2
  }

  devise :database_authenticatable,
         :registerable,
         :recoverable,
         :rememberable,
         :validatable,
         :confirmable

  validates :first_name, presence: true
  validates :last_name, presence: true

  has_many :services,
         dependent: :destroy

  has_many :favorites, dependent: :destroy
  has_many :favorite_services,
           through: :favorites,
           source: :service

  has_many :cart_items,
         dependent: :destroy

  has_many :cart_services,
         through: :cart_items,
         source: :service

  has_many :buyer_orders,
         class_name: "Order",
         foreign_key: :buyer_id,
         dependent: :destroy

  has_many :reviews,
         dependent: :destroy

  has_many :seller_orders,
         class_name: "Order",
         foreign_key: :seller_id,
         dependent: :destroy
  has_one_attached :avatar

  def completed_orders_count
    seller_orders.completed.count
  end

  def average_rating
    reviews.average(:rating).to_f.round(1)
  end
end