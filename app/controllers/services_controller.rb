class ServicesController < ApplicationController
  before_action :set_service, only: %i[ show edit update destroy ]

  def index
    @services = Service.ordered
  end

  def show
  end

  def new
    @service = Service.new(vat_rate: 20.0)
  end

  def create
    @service = Service.new(service_params)

    if @service.save
      redirect_to @service, notice: t("flash.created", model: Service.model_name.human)
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @service.update(service_params)
      redirect_to @service, notice: t("flash.updated", model: Service.model_name.human)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @service.destroy!
    redirect_to services_path, notice: t("flash.destroyed", model: Service.model_name.human)
  end

  private

    def set_service
      @service = Service.find(params[:id])
    end

    def service_params
      params.require(:service).permit(:name, :description, :default_unit_price_ht, :daily_rate_ht, :vat_rate)
    end
end
