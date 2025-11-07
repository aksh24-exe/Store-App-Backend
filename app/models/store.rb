class Store < ApplicationRecord
  has_many :products, dependent: :destroy
  validates :store_name, presence: true, uniqueness: true, length: { minimum: 3 }
  validates :store_description, length: { maximum: 300 }
  validates :address, presence: true
end
