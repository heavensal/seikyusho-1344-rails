class ProjectsController < ApplicationController
  before_action :set_project, only: %i[ show edit update destroy ]

  def index
    @projects = Project.includes(:client).order(created_at: :desc)
  end

  def show
    @invoices = @project.invoices.recent
  end

  def new
    @project = Project.new(client_id: params[:client_id])
  end

  def create
    @project = Project.new(project_params)

    if @project.save
      redirect_to @project, notice: t("flash.created", model: Project.model_name.human)
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @project.update(project_params)
      redirect_to @project, notice: t("flash.updated", model: Project.model_name.human)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @project.destroy!
    redirect_to projects_path, notice: t("flash.destroyed", model: Project.model_name.human)
  end

  private

    def set_project
      @project = Project.find(params[:id])
    end

    def project_params
      params.require(:project).permit(:client_id, :name, :description, :status, :notes)
    end
end
