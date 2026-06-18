module Invoices
  class PdfGenerator
    def self.call(invoice)
      new(invoice).call
    end

    def initialize(invoice)
      @invoice = invoice
    end

    def call
      html = ApplicationController.render(
        template: "invoices/pdf",
        layout: "pdf",
        assigns: { invoice: invoice }
      )

      pdf_data = Grover.new(html, **grover_options).to_pdf

      invoice.pdf.attach(
        io: StringIO.new(pdf_data),
        filename: "#{invoice.number}.pdf",
        content_type: "application/pdf"
      )

      invoice.pdf
    end

    private

      attr_reader :invoice

      def grover_options
        Grover.configuration.options.merge(
          display_url: Rails.application.routes.url_helpers.root_url,
          executable_path: PuppeteerPath.executable
        )
      end
  end
end
