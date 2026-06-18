email = ENV.fetch("ADMIN_EMAIL")
password = ENV.fetch("ADMIN_PASSWORD")

User.find_or_create_by!(email_address: email) do |user|
  user.password = password
  user.password_confirmation = password
end

if Client.none?
  client = Client.create!(
    company_name: "Betkoins SAS",
    first_name: "Jean",
    last_name: "Dupont",
    email: "contact@betkoins.example",
    city: "Paris",
    postal_code: "75001",
    country: "France"
  )

  project = client.projects.create!(name: "Betkoins", description: "Plateforme SaaS", status: :active)

  service = Service.create!(
    name: "Développement SaaS",
    description: "Développement et intégration",
    default_unit_price_ht: 1200,
    vat_rate: 20
  )

  invoice = Invoice.create!(
    client: client,
    project: project,
    issue_date: Date.current,
    due_date: Date.current + 30.days,
    status: :sent,
    invoice_items_attributes: [
      {
        description: service.name,
        quantity: 1,
        unit_price_ht: service.default_unit_price_ht,
        vat_rate: service.vat_rate,
        service: service,
        position: 0
      }
    ]
  )
  invoice.recalculate_totals!

  puts "Seed OK — admin : #{email} (identifiants dans .env)"
end
