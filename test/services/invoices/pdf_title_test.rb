require "test_helper"

module Invoices
  class PdfTitleTest < ActiveSupport::TestCase
    test "formats title lines" do
      client = Client.create!(
        company_name: "Maison NANS",
        country: "France"
      )
      invoice = Invoice.create!(
        client: client,
        issue_date: Date.new(2026, 5, 30),
        invoice_items_attributes: [
          { description: "Consultation Digitale", quantity: 1, unit_price_ht: 100, vat_rate: 0, position: 0 }
        ]
      )

      title = PdfTitle.call(invoice)

      assert_equal "Facture #{client.code}/#{invoice.client_sequence} 2026-05-30 Maison NANS", title[:line1]
      assert_equal "Consultation Digitale", title[:line2]
    end
  end
end
