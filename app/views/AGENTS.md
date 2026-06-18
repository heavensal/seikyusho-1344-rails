# Guide des vues (`app/views/`)

Documentation pour agents IA (Cursor, Codex, Copilot) travaillant sur l’interface de **#1344 Solutions CRM**.

## Stack UI

- **ERB** + **Tailwind CSS v4** (`app/assets/tailwind/application.css`)
- **Hotwire Turbo** (navigation, formulaires) — pas de SPA React/Vue
- **Stimulus** : usage restreint (voir ci-dessous)

## Design system (obligatoire)

- **Mobile first** : styles de base pour petit écran, puis `sm:`, `md:`, `lg:` pour élargir
- **Thème sombre** : fond `zinc-950`, surfaces `zinc-900`, texte `zinc-100` / `zinc-400`
- **Accent argenté** : boutons primaires et liens actifs via les helpers (`primary_button_class`, `nav_link_class`, etc.) — dégradé zinc clair, bordures `zinc-400/30`

**Ne pas** réintroduire un thème clair (`bg-white`, `bg-slate-50`) dans l’app authentifiée.

**Exception** : templates **PDF** (`invoices/pdf`, layout `pdf`) — fond blanc, lisibilité impression.

### Helpers à utiliser (ne pas dupliquer les classes)

| Helper | Usage |
|--------|--------|
| `UiHelper#card_class` | Cartes / panneaux |
| `UiHelper#input_class` | Champs formulaire |
| `UiHelper#table_wrapper_class` | Conteneur tableau responsive |
| `UiHelper#table_class` | `<table>` |
| `UiHelper#table_head_class` | `<thead>` |
| `NavigationHelper#primary_button_class` | CTA principal |
| `NavigationHelper#secondary_button_class` | Actions secondaires |
| `NavigationHelper#nav_link_class(path)` | Liens navigation |
| `ApplicationHelper#format_currency` | Montants |
| `ApplicationHelper#status_badge_class` | Badges statut |

Partials partagés : `shared/flash`, `shared/form_errors`, `layouts/sidebar`, `layouts/mobile_nav`.

## HTML & Tailwind

1. **Préférer le HTML sémantique** : `nav`, `main`, `header`, `table`, `label` + `for`
2. **Une responsabilité par partial** : `_form`, `_row`, listes dans l’index
3. **Tables** : toujours dans `table_wrapper_class` + `overflow-x-auto` pour mobile
4. **Espacement** : `px-4 py-4` mobile → `lg:px-8 lg:py-6` desktop
5. **Pas de CSS inline** sauf cas PDF / email
6. **Pas de classes Tailwind arbitraires** inutiles ; réutiliser les helpers
7. **Français** dans les libellés visibles (i18n `config/locales/fr.yml` si réutilisable)

## Stimulus — règles strictes

### Interdit sans demande explicite de l’utilisateur

- Créer un **nouveau** contrôleur Stimulus (`app/javascript/controllers/*_controller.js`)
- Ajouter `data-controller` pour de la logique qu’on peut faire en HTML/CSS

### Autorisé

- **Réutiliser** un contrôleur existant pour garder le même UX :
  - `invoice-items` — lignes dynamiques de facture (`data-controller="invoice-items"`, `data-action="invoice-items#add|remove"`)
- Turbo (`data-turbo-method`, `data-turbo-confirm`) et formulaires Rails classiques

### Alternatives sans JS

- Menu mobile : `<details>` / `<summary>` (voir `layouts/mobile_nav`)
- Affichage conditionnel : ERB, CSS `hidden` / `lg:flex`

## Structure des dossiers

```
app/views/
  layouts/          # application, pdf, sidebar, mobile_nav
  shared/           # flash, form_errors
  auth/             # sessions, passwords (non connecté)
  dashboard/
  clients/
  projects/
  services/
  invoices/         # dont pdf.html.erb (thème clair)
```

## Checklist avant de livrer une vue

- [ ] Mobile first testé (320px → desktop)
- [ ] Helpers UI utilisés, pas de palette slate/claire hors PDF
- [ ] Aucun nouveau Stimulus sans demande
- [ ] Turbo compatible (pas de `onclick` inline)
- [ ] `content_for :page_title` sur les pages authentifiées
