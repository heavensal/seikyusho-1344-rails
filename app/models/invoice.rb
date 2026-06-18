class Invoice < ApplicationRecord
  belongs_to :client
  belongs_to :project, optional: true
  has_many :invoice_items, -> { order(:position) }, dependent: :destroy, inverse_of: :invoice
  has_one_attached :pdf

  accepts_nested_attributes_for :invoice_items, allow_destroy: true, reject_if: proc { |attrs| attrs["description"].blank? }

  enum :status, {
    draft: "draft",
    sent: "sent",
    paid: "paid",
    cancelled: "cancelled"
  }, default: :draft

  validates :issue_date, presence: true
  validates :number, presence: true, uniqueness: true, on: :update
  validates :client_sequence, presence: true, on: :update

  before_validation :assign_number, on: :create

  scope :recent, -> { order(issue_date: :desc, created_at: :desc) }
  scope :unpaid, -> { where(status: [ :draft, :sent ]) }

  def mark_paid!
    update!(status: :paid, paid_at: Time.current)
  end

  def mark_unpaid!
    update!(status: :sent, paid_at: nil)
  end

  def recalculate_totals!
    items = invoice_items.reload
    self.subtotal_ht = items.sum { |item| item.line_total_ht }
    self.vat_amount = items.sum { |item| item.line_vat_amount }
    self.total_ttc = subtotal_ht + vat_amount
    update_columns(subtotal_ht:, vat_amount:, total_ttc:) if persisted?
  end

  def duplicate!
    transaction do
      copy = dup
      copy.number = nil
      copy.client_sequence = nil
      copy.status = :draft
      copy.paid_at = nil
      copy.issue_date = Date.current
      copy.save!
      invoice_items.each do |item|
        copy.invoice_items.create!(item.attributes.except("id", "invoice_id", "created_at", "updated_at"))
      end
      copy.recalculate_totals!
      copy
    end
  end

  private

    def assign_number
      return if number.present?

      self.client_sequence = client.lock!.invoice_count + 1
      client.increment!(:invoice_count)
      self.number = Invoices::NumberGenerator.call(self)
    end
end
