class InvoiceItem < ApplicationRecord
  belongs_to :invoice
  belongs_to :service, optional: true

  validates :description, presence: true
  validates :quantity, numericality: { greater_than: 0 }
  validates :unit_price_ht, numericality: { greater_than_or_equal_to: 0 }

  after_save :update_invoice_totals
  after_destroy :update_invoice_totals

  def line_total_ht
    (quantity * unit_price_ht).round(2)
  end

  def line_vat_amount
    (line_total_ht * vat_rate / 100).round(2)
  end

  def line_total_ttc
    line_total_ht + line_vat_amount
  end

  private

    def update_invoice_totals
      invoice.recalculate_totals!
    end
end
