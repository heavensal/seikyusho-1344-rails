module ApplicationHelper
  def format_currency(amount)
    number_to_currency(amount, unit: "€", separator: ",", delimiter: " ", format: "%n %u")
  end

  def status_badge_class(status)
    case status.to_s
    when "paid", "completed", "active"
      "bg-emerald-500/15 text-emerald-300 ring-1 ring-emerald-500/30"
    when "sent", "on_hold"
      "bg-amber-500/15 text-amber-200 ring-1 ring-amber-500/30"
    when "draft"
      "bg-zinc-700/50 text-zinc-300 ring-1 ring-zinc-600"
    when "cancelled"
      "bg-rose-500/15 text-rose-300 ring-1 ring-rose-500/30"
    else
      "bg-zinc-700/50 text-zinc-300 ring-1 ring-zinc-600"
    end
  end

  def invoice_status_label(status)
    t("invoices.statuses.#{status}", default: status.to_s.humanize)
  end

  def project_status_label(status)
    t("projects.statuses.#{status}", default: status.to_s.humanize)
  end
end
