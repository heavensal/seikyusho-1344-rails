class Service < ApplicationRecord
  has_many :invoice_items, dependent: :nullify

  validates :name, presence: true, uniqueness: true
  validates :default_unit_price_ht, numericality: { greater_than_or_equal_to: 0 }
  validates :vat_rate, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 100 }

  scope :ordered, -> { order(:name) }

  def label_with_price
    "#{name} (#{default_unit_price_ht} € HT)"
  end
end
