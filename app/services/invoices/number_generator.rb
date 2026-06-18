module Invoices
  class NumberGenerator
    def self.call(invoice)
      new(invoice).call
    end

    def initialize(invoice)
      @invoice = invoice
    end

    def call
      parts = [
        "FACTURE",
        invoice.client.code,
        format("%03d", invoice.client_sequence),
        invoice.issue_date.strftime("%Y-%m-%d"),
        project_slug
      ]
      parts.join("-")
    end

    private

      attr_reader :invoice

      def project_slug
        if invoice.project
          invoice.project.slug_for_invoice
        else
          "GENERAL"
        end
      end
  end
end
