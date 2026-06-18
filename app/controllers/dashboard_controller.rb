class DashboardController < ApplicationController
  def show
    @revenue = Invoice.paid.sum(:total_ttc)
    @unpaid_invoices = Invoice.unpaid.includes(:client).recent.limit(10)
    @recent_invoices = Invoice.includes(:client, :project).recent.limit(5)
    @recent_clients = Client.recent.limit(5)
    @recent_projects = Project.includes(:client).recent.limit(5)
  end
end
