# Guide agents — #1344 Solutions CRM

## Contexte

Application Rails **privée mono-utilisateur**. Pas de SaaS multi-tenant.

## Principes

- Rails 8, SQLite en prod, Hotwire + Tailwind
- PDF : **Grover** + **Puppeteer** (`npm install`, `lib/puppeteer_path.rb`)
- Fichiers : **Active Storage**
- Secrets : `.env` (`ADMIN_EMAIL`, `ADMIN_PASSWORD`) via `dotenv-rails`
- Auth : `app/controllers/auth/`

## UI

- **Mobile first**, responsive, **thème sombre** + accents argentés
- Lire **`app/views/AGENTS.md`** avant toute modification de vues
- **Ne pas créer de Stimulus** sans demande explicite ; réutiliser `invoice-items` si besoin

## Ne pas faire

- Sur-abstraire, PostgreSQL/Redis/Sidekiq sans besoin
- Thème clair dans l'app (sauf templates PDF)
