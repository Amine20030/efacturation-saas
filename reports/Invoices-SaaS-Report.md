---
title: "PROJET DE STAGE – Invoices SaaS (Multi‑Tenant)"
subtitle: "Année 2024–2025 – Ingénierie Informatique et Réseaux"
author: "Réalisé par: ……………………………  |  Encadré par: ……………………………"
lang: fr-FR
toc: true
toc-depth: 3
number-sections: true
fontsize: 11pt
geometry: margin=2.5cm
---

\newpage

# Dédicace

Nous tenons à dédier ce modeste travail…

\newpage

# Remerciements

Nous remercions toutes les personnes…

\newpage

# Résumé

Ce rapport présente la conception et la mise en œuvre d’une application SaaS multi‑tenant de facturation (Invoices SaaS)…

\newpage

# Abstract

This report presents the design and implementation of a multi‑tenant invoicing SaaS application…

\newpage

# Glossaire

- SFD: Spécifications Fonctionnelles Détaillées
- UML: Unified Modeling Language
- JWT: JSON Web Token
- IHM: Interface Homme Machine
- PDF: Portable Document Format

\newpage

# Liste des figures

Note: les figures seront générées et/ou insérées après validation (placeholders fournis ci‑dessous).

\newpage

# Liste des tableaux

(à compléter selon les besoins)

\newpage

# Introduction générale

L’application Invoices SaaS est une solution de facturation multi‑tenant… Objectifs, enjeux, périmètre, méthodologie.

\newpage

# Chapitre 1 : Présentation de l’organisme d’accueil et du projet

## 1.1 Présentation générale

Contexte, objectifs, périmètre du produit.

## 1.2 Méthodologie de conduite de projet

Approche Agile/Scrum, cérémonies, rôles, outils.

## 1.3 Enjeux et contraintes

Sécurité, performance PDF/paiements, UX, scalabilité multi‑tenant.

\newpage

# Chapitre 2 : Analyse et spécifications

## 2.1 Acteurs du système

- Super Admin: gestion des plans d’abonnement, CMS, transactions globales.
- Admin: gestion locataire (clients, produits, taxes, devis, factures, paramètres, templates, devises, paiements).
- Client: consultation et paiement de ses factures, historique transactions.

## 2.2 Besoins fonctionnels

- Comptes et rôles (Spatie), redirections post‑login.
- Multi‑tenancy par `tenant_id` et middleware dédié.
- Facturation (création, envoi, rappels, PDF, exports, paiements partiels/total, transactions).
- Devis (PDF, conversion en facture).
- Produits/Catégories/Taxes.
- Multi‑devises et multi‑langues.
- CMS landing.

## 2.3 Besoins non fonctionnels

Sécurité, performance, fiabilité, internationalisation, observabilité, conformité.

## 2.4 Cas d’utilisation (UML)

```mermaid
flowchart TB
  actor((Super Admin))
  subgraph SuperAdminApp
    A[Gérer plans d'abonnement]
    B[Gérer transactions globales]
    C[Gérer CMS landing]
    D[Paramètres plateforme]
  end
  actor --> A
  actor --> B
  actor --> C
  actor --> D
```

```mermaid
flowchart TB
  actor((Admin))
  subgraph AdminApp
    A[Dashboard]
    B[Gérer clients]
    C[Gérer produits, catégories, taxes]
    D[Gérer factures & devis]
    E[Générer/Imprimer PDF]
    F[Encaisser paiements]
    G[Transactions]
    H[Paramètres locataire]
    I[Templates d'invoice]
    J[Multi‑devises & langues]
  end
  actor --> A
  actor --> B
  actor --> C
  actor --> D
  actor --> E
  actor --> F
  actor --> G
  actor --> H
  actor --> I
  actor --> J
```

```mermaid
flowchart TB
  actor((Client))
  subgraph ClientPortal
    A[Dashboard]
    B[Voir factures]
    C[Payer facture]
    D[Transactions]
    E[Télécharger/Imprimer PDF]
  end
  actor --> A
  actor --> B
  actor --> C
  actor --> D
  actor --> E
```

\newpage

# Chapitre 3 : Conception (UML)

## 3.1 Diagramme de classes

```mermaid
classDiagram
  class User {
    id
    first_name
    last_name
    email
    password
    language
    tenant_id
    status
    email_verified_at
  }
  class Role { id name display_name is_default guard_name }
  class Permission { id name guard_name }
  class Tenant { id tenant_username data }
  class Client { id user_id address country_id state_id city_id postal_code }
  class Product { id name price category_id tax_id tenant_id }
  class Category { id name tenant_id }
  class Tax { id name value tenant_id }
  class Currency { id name icon code }
  class Setting { id key value tenant_id }
  class Invoice { id invoice_id client_id currency_id status issue_date due_date tenant_id }
  class InvoiceItem { id invoice_id product_id quantity price }
  class Payment { id invoice_id amount method status reference }
  class SubscriptionPlan { id name price frequency }
  class Subscription { id user_id plan_id status gateway }

  User --> Client : has one
  Tenant "1" o-- "many" User : tenant_id
  Tenant "1" o-- "many" Setting
  User "many" -- "many" Role : spatie
  Role "many" -- "many" Permission : spatie
  Client "1" -- "many" Invoice
  Invoice "1" -- "many" InvoiceItem
  Invoice "1" -- "many" Payment
  Product "many" -- "1" Category
  Product "many" -- "1" Tax
  Invoice "many" -- "1" Currency
  User "1" -- "many" Subscription
  Subscription "many" -- "1" SubscriptionPlan
```

## 3.2 Séquences clés

### 3.2.1 Auth + Tenancy

```mermaid
sequenceDiagram
  participant U as User
  participant Web as Web Routes
  participant Auth as Auth Guard
  participant MT as MultiTenantMiddleware
  participant C as Controller

  U->>Web: POST /login
  Web->>Auth: validate credentials
  Auth-->>Web: user + roles
  Web->>Web: redirect by role
  U->>Web: GET /admin/dashboard
  Web->>MT: multi_tenant
  MT-->>Web: tenancy initialized (except super_admin)
  Web->>C: index()
```

### 3.2.2 Cycle facture

```mermaid
flowchart TD
  A[Créer facture] -->|draft or sent| B{Statut}
  B -- draft --> C[Enregistrer]
  B -- sent --> D[Envoyer email + lien PDF]
  D --> E[Client consulte]
  E --> F{Paiement?}
  F -- Oui --> G[Créer Payment + MAJ statut]
  G --> H[Paid]
  F -- Non --> I[Overdue + rappels]
```

### 3.2.3 PDF

```mermaid
sequenceDiagram
  participant U as User
  participant IC as InvoiceController
  participant Repo as InvoiceRepository
  participant V as Blade Template
  participant PDF as DomPDF

  U->>IC: GET /invoices/{id}/pdf
  IC->>Repo: getPdfData()
  Repo-->>IC: data (client, items, taxes, template)
  IC->>V: render template view
  V-->>IC: HTML
  IC->>PDF: loadView(HTML)
  PDF-->>U: stream pdf
```

\newpage

# Chapitre 4 : Architecture & Technologies

## 4.1 Architecture

```mermaid
flowchart LR
  B[Browser/Client] -->|HTTP| W[Web (Laravel)]
  subgraph W[Laravel App]
    P[Presentation\nBlade + Livewire] --> C[Controllers]
    C --> R[Repositories/Services]
    R --> M[Eloquent Models\n(Tenant Scoped)]
    C -. Tenancy .- T[Tenancy Middleware\nResolver]
  end
  M --> DB[(MySQL)]
  C --> PDF[DomPDF]
  C --> EXL[Excel Export]
  C --> PGW[Payment Gateways\nStripe/PayPal/Razorpay/Paystack]
```

## 4.2 Technologies

Laravel, Livewire, Spatie Permissions, Stancl Tenancy, DomPDF, Maatwebsite/Excel, Stripe/PayPal/Razorpay/Paystack.

## 4.3 Internationalisation & Devises

Langues (EN, FR, ES, DE, RU, PT, AR, ZH, TR). Devises ISO avec code/icône.

\newpage

# Chapitre 5 : Implémentation des fonctionnalités

## 5.1 Factures

Création, envoi, rappels, PDF, exports, paiements partiels/total, transactions.

## 5.2 Devis

PDF, conversion en facture.

## 5.3 Produits/Catégories/Taxes

Gestion complète, intégration au calcul des lignes de facture.

## 5.4 Paiements

Stripe (Checkout), PayPal, Razorpay, Paystack.

\newpage

# Chapitre 6 : Qualité, sécurité, performance

Validations, middlewares, protection XSS/CSRF, logs/erreurs, performance PDF/DB, tests (à compléter).

\newpage

# Chapitre 7 : Interfaces (placeholders)

- (image:home page)
- (image:admin dashboard)
- (image:invoice template)
- (image:currencies)
- (image:client dashboard)
- (image:client invoice)

\newpage

# Conclusion générale et perspectives

Synthèse, limites, perspectives d’évolution.

# Webographie

Liens techniques, documentation packages, références méthodologiques.









