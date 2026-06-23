class Order < ApplicationRecord
  belongs_to :buyer,
             class_name: "User"

  belongs_to :seller,
             class_name: "User"

  belongs_to :service

  has_many_attached :delivered_files
  
  has_one :order_requirement,
        dependent: :destroy

  has_one :review,
        dependent: :destroy

  enum :status, {
    pending: 0,
    accepted: 1,
    in_progress: 2,
    delivered: 3,
    completed: 4,
    cancelled: 5
  }
end
