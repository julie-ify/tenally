# Tenally

Tenally is a **multi-tenant billing and subscription management platform** that enables businesses to manage customer subscriptions, recurring payments, and invoices, while Tenally itself operates as a SaaS with its own billing layer.

This project models **real-world SaaS payment architecture**, with strict separation between:

- Tenally billing its business customers
- Businesses billing their own end customers

## Core Concepts

Tenally supports **two independent money flows**:

1. **Business → Tenally**  
   Businesses pay Tenally via a SaaS subscription.

2. **Customer → Business**  
   End customers pay businesses for products or services.

These flows are intentionally isolated to ensure security, clarity, and scalability.

## Local Development

### Prerequisites

- Ruby 3.x
- Rails 7.x
- Node.js 18+
- PostgreSQL
- Stripe CLI

### Setup

```bash
git clone https://github.com/your-username/tenally.git
cd tenally
bundle install
rails db:setup
```

### Run App Using Docker

- Start app

```bash
docker compose -f docker-compose.dev.yml build && docker compose -f docker-compose.dev.yml up
```

This will start server on `http://localhost:3000`

- Stop app

```bash
docker compose -f docker-compose.dev.yml down
```

- Reset the database

```bash
docker volume rm tenally_db_data
```
