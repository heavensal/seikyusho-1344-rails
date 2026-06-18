class CreateBusinessSchema < ActiveRecord::Migration[8.1]
  def change
    create_table :clients do |t|
      t.string :code, null: false
      t.string :company_name
      t.string :first_name
      t.string :last_name
      t.string :email
      t.string :phone
      t.string :address
      t.string :postal_code
      t.string :city
      t.string :country, null: false, default: "France"
      t.string :siret
      t.string :vat_number
      t.text :notes
      t.integer :invoice_count, null: false, default: 0

      t.timestamps
    end
    add_index :clients, :code, unique: true
    add_index :clients, :company_name

    create_table :projects do |t|
      t.references :client, null: false, foreign_key: true
      t.string :name, null: false
      t.text :description
      t.string :status, null: false, default: "active"
      t.text :notes

      t.timestamps
    end
    add_index :projects, [ :client_id, :name ]

    create_table :services do |t|
      t.string :name, null: false
      t.text :description
      t.decimal :default_unit_price_ht, precision: 12, scale: 2, null: false, default: 0
      t.decimal :daily_rate_ht, precision: 12, scale: 2
      t.decimal :vat_rate, precision: 5, scale: 2, null: false, default: 20.0

      t.timestamps
    end
    add_index :services, :name, unique: true

    create_table :invoices do |t|
      t.references :client, null: false, foreign_key: true
      t.references :project, foreign_key: true
      t.string :number, null: false
      t.integer :client_sequence, null: false
      t.date :issue_date, null: false
      t.date :due_date
      t.string :status, null: false, default: "draft"
      t.datetime :paid_at
      t.text :notes
      t.decimal :subtotal_ht, precision: 12, scale: 2, null: false, default: 0
      t.decimal :vat_amount, precision: 12, scale: 2, null: false, default: 0
      t.decimal :total_ttc, precision: 12, scale: 2, null: false, default: 0

      t.timestamps
    end
    add_index :invoices, :number, unique: true
    add_index :invoices, :status
    add_index :invoices, :issue_date

    create_table :invoice_items do |t|
      t.references :invoice, null: false, foreign_key: true
      t.references :service, foreign_key: true
      t.string :description, null: false
      t.decimal :quantity, precision: 10, scale: 2, null: false, default: 1
      t.decimal :unit_price_ht, precision: 12, scale: 2, null: false, default: 0
      t.decimal :vat_rate, precision: 5, scale: 2, null: false, default: 20.0
      t.integer :position, null: false, default: 0

      t.timestamps
    end
    add_index :invoice_items, [ :invoice_id, :position ]
  end
end
