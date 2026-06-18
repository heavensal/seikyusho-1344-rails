module Invoices
  class PdfTitle
    def self.call(invoice)
      new(invoice).call
    end

    def initialize(invoice)
      @invoice = invoice
    end

    # Ligne 1 : Facture CL0018/20 2026-05-30 Maison NANS
    # Ligne 2 : Consultation Digitale (prestation principale)
    def call
      {
        line1: [
          "Facture",
          "#{invoice.client.code}/#{invoice.client_sequence}",
          invoice.issue_date.strftime("%Y-%m-%d"),
          client_label
        ].join(" "),
        line2: prestation_label
      }
    end

    private

      attr_reader :invoice

      def client_label
        invoice.client.company_name.presence || invoice.client.display_name
      end

      def prestation_label
        invoice.invoice_items.first&.description.presence ||
          invoice.project&.name.presence ||
          "Prestation"
      end
  end
end
