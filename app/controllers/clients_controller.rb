class ClientsController < ApplicationController
  before_action :set_client, only: %i[ show edit update destroy ]

  def index
    @clients = Client.order(:company_name, :last_name).includes(:projects)
  end

  def show
    @projects = @client.projects.recent
    @invoices = @client.invoices.recent.limit(10)
  end

  def new
    @client = Client.new(country: "France")
  end

  def create
    @client = Client.new(client_params)

    if @client.save
      redirect_to @client, notice: t("flash.created", model: Client.model_name.human)
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @client.update(client_params)
      redirect_to @client, notice: t("flash.updated", model: Client.model_name.human)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @client.invoices.exists?
      redirect_to @client, alert: "Impossible de supprimer un client avec des factures."
    else
      @client.destroy!
      redirect_to clients_path, notice: t("flash.destroyed", model: Client.model_name.human)
    end
  end

  private

    def set_client
      @client = Client.find(params[:id])
    end

    def client_params
      params.require(:client).permit(
        :company_name, :first_name, :last_name, :email, :phone,
        :address, :postal_code, :city, :country, :siret, :vat_number, :notes
      )
    end
end
