class Project < ApplicationRecord
  belongs_to :client
  has_many :invoices, dependent: :nullify

  enum :status, {
    draft: "draft",
    active: "active",
    on_hold: "on_hold",
    completed: "completed",
    cancelled: "cancelled"
  }, default: :active

  validates :name, presence: true

  scope :recent, -> { order(created_at: :desc) }

  def slug_for_invoice
    name.parameterize(separator: "_").upcase
  end
end
