class Service < ApplicationRecord
  belongs_to :user

  has_many_attached :images

  enum :status, {
    draft: 0,
    published: 1
  }

  validates :title,
            :description,
            :price,
            :delivery_days,
            presence: true

  has_many :cart_items,
         dependent: :destroy

  has_many :orders,
        dependent: :destroy

  has_many :reviews,
        dependent: :destroy
end