class OrderRequirement < ApplicationRecord
  belongs_to :order

  validates :details,
            presence: true
end