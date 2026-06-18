class Client < ApplicationRecord
  has_many :projects, dependent: :destroy
  has_many :invoices, dependent: :restrict_with_error

  validates :code, presence: true, uniqueness: true
  validates :company_name, presence: true, unless: -> { first_name.present? || last_name.present? }
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }, allow_blank: true

  before_validation :assign_code, on: :create

  scope :recent, -> { order(created_at: :desc) }

  def display_name
    company_name.presence || [ first_name, last_name ].compact.join(" ")
  end

  def full_address
    [ address, [ postal_code, city ].compact.join(" "), country ].compact_blank.join("\n")
  end

  private

    def assign_code
      return if code.present?

      next_number = (Client.maximum(:id) || 0) + 1
      self.code = format("CL%03d", next_number)
    end
end
