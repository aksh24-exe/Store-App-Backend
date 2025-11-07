class Product < ApplicationRecord
  belongs_to :store

  enum :product_type, %i[EATABLE DRINKABLE MIXTURE MEDICINE]
  validates :name, presence: true
  validates :price, numericality: { greater_than: 0, message: "must be greater than 0" }, presence: true
  validates :expiry_date, presence: true
  validate  :expiry_date_must_be_in_future

  private

  def expiry_date_must_be_in_future
    return if expiry_date.blank?

    if expiry_date <= Date.today
      errors.add(:expiry_date, "must be in the future")
    end
  end
end
