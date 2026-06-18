# CRM & Facturation — #1344 Solutions

Application Rails 8 privée pour la gestion clients, projets, prestations et factures PDF.

## Stack

- Ruby on Rails 8.1 + SQLite (production)
- Hotwire + Tailwind CSS (thème sombre, mobile first)
- Authentification session (`Auth::SessionsController`)
- Active Storage + **Puppeteer** (via Grover) pour les PDF

## Configuration

```bash
cp .env.example .env
# Éditer ADMIN_EMAIL et ADMIN_PASSWORD
```

Variables :

| Variable | Description |
|----------|-------------|
| `ADMIN_EMAIL` | Compte admin (seed + connexion) |
| `ADMIN_PASSWORD` | Mot de passe admin |

Le fichier `.env` n'est **jamais** versionné.

## Démarrage

```bash
bin/setup          # bundle, npm, .env, db:prepare
# ou manuellement :
bundle install
npm install        # Puppeteer + Chromium
bin/rails db:prepare db:seed
bin/dev
```

## PDF (Puppeteer + Grover)

```bash
npm install
npm run puppeteer:path   # affiche le binaire Chromium
```

Sur une facture : **Générer PDF**. Le rendu HTML utilise le layout `pdf` (thème clair pour l'impression).

## Documentation agents

- `AGENTS.md` — contexte projet
- `app/views/AGENTS.md` — règles UI, Tailwind, Stimulus

## Routes auth

- Connexion : `/auth/session/new`
- Déconnexion : `DELETE /auth/session`

## Déploiement

Kamal : `config/deploy.yml`. Prévoir Node + `npm install` sur le serveur ou dans l'image Docker pour Puppeteer.
