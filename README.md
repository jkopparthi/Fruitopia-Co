# Fruitopia Co.

An online store for exotic and seasonal fruit, mystery boxes and gift boxes,
built for a Winnipeg fruit business. Ruby on Rails 7.1, SQLite, ActiveAdmin,
Devise and Bootstrap (Bootswatch Flatly) with an SCSS lime theme.

GitHub: https://github.com/jkopparthi/Fruitopia-Co

## Setup

Requires Ruby 3.3.6, Node.js and libvips (for image resizing).

    bundle install
    bin/rails db:setup        # creates the database and loads the seed data
    bin/rails server          # http://localhost:3000

Admin panel: http://localhost:3000/admin
Admin login: admin@fruitopia.test / password123

The seed creates 13 provinces and territories with GST/PST/HST rates, categories,
tags, About and Contact pages, and 100+ products. Extra products are imported
from the Fruityvice API (https://www.fruityvice.com); if the API cannot be
reached, the rest of the seed still runs.

## Features

Customers
- Browse by front page, category, and product page, with breadcrumbs
- Filter by on sale, new (3 days) and recently updated
- Keyword search with a category dropdown
- Paginated product lists (Kaminari)
- Session shopping cart with separate quantity update and remove
- Checkout with an invoice that shows GST, PST and HST for the chosen province
- Sign up and sign in (Devise), saved address and province, past orders

Administrators (ActiveAdmin)
- Add, edit and delete products, with image upload and tags
- Manage categories, tags, provinces and tax rates
- Edit the About and Contact pages
- List customers with their orders, and change order status (new, paid, shipped)

Orders copy the unit price and tax rates at checkout, so later changes to
prices or tax rates do not change past orders.

Not included: online payment (Stripe) and cloud hosting.

## Tests and code quality

Rubocop (rails-omakase rules):

    bundle exec rubocop

Cypress end-to-end tests for sign up and sign in, with happy and unhappy paths.
Start the server first, then in a second terminal:

    npx cypress run

GitHub Actions (`.github/workflows/ci.yml`) runs Rubocop and Cypress on every push.

## Docker

    docker build -t fruitopia .
    docker run -d --name fruitopia -p 3000:3000 \
      -e SECRET_KEY_BASE=$(openssl rand -hex 64) \
      -v fruitopia_data:/rails/storage fruitopia
    docker exec fruitopia ./bin/rails db:seed

Then open http://localhost:3000. More details are in `docs/DOCKER.md`.

## Project notes

- Branches: `storefront`, `quality-and-tests`, `ci-pipeline`, `docker-support`,
  `html-validation` and `readme-docs`, each merged into `main`.
- Page markup was checked with the W3C Nu HTML Checker.
