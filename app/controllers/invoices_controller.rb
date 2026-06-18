class InvoicesController < ApplicationController
  before_action :set_invoice, only: %i[ show edit update destroy duplicate mark_paid mark_unpaid generate_pdf download_pdf ]

  def index
    @invoices = Invoice.includes(:client, :project).recent
  end

  def show
  end

  def new
    @invoice = Invoice.new(
      client_id: params[:client_id],
      project_id: params[:project_id],
      issue_date: Date.current,
      due_date: Date.current + 30.days
    )
    @invoice.invoice_items.build
    load_form_collections
  end

  def create
    @invoice = Invoice.new(invoice_params)

    if @invoice.save
      @invoice.recalculate_totals!
      redirect_to @invoice, notice: t("flash.created", model: Invoice.model_name.human)
    else
      load_form_collections
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    load_form_collections
  end

  def update
    if @invoice.update(invoice_params)
      @invoice.recalculate_totals!
      redirect_to @invoice, notice: t("flash.updated", model: Invoice.model_name.human)
    else
      load_form_collections
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @invoice.destroy!
    redirect_to invoices_path, notice: t("flash.destroyed", model: Invoice.model_name.human)
  end

  def duplicate
    copy = @invoice.duplicate!
    redirect_to copy, notice: "Facture dupliquée."
  end

  def mark_paid
    @invoice.mark_paid!
    redirect_to @invoice, notice: "Facture marquée comme payée."
  end

  def mark_unpaid
    @invoice.mark_unpaid!
    redirect_to @invoice, notice: "Facture marquée comme impayée."
  end

  def generate_pdf
    Invoices::PdfGenerator.call(@invoice)
    redirect_to @invoice, notice: "PDF généré avec succès."
  rescue StandardError => e
    redirect_to @invoice, alert: "Erreur lors de la génération du PDF : #{e.message}"
  end

  def download_pdf
    if @invoice.pdf.attached?
      redirect_to rails_blob_path(@invoice.pdf, disposition: "attachment"), allow_other_host: true
    else
      redirect_to @invoice, alert: "Aucun PDF disponible. Générez-le d'abord."
    end
  end

  private

    def set_invoice
      @invoice = Invoice.find(params[:id])
    end

    def load_form_collections
      @clients = Client.order(:company_name)
      @projects = Project.includes(:client).order(:name)
      @services = Service.ordered
    end

    def invoice_params
      params.require(:invoice).permit(
        :client_id, :project_id, :issue_date, :due_date, :status, :notes,
        invoice_items_attributes: [ :id, :service_id, :description, :quantity, :unit_price_ht, :vat_rate, :position, :_destroy ]
      )
    end
end
