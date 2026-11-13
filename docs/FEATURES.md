# Fruitopia Co. - rubric feature map

Use this to prepare for a marking session. Demo logins: admin `admin@fruitopia.test` / `password123` at `/admin`.
Customers sign up themselves at `/customers/sign_up`.

| # | Feature | Where it lives | How to demo |
|---|---------|----------------|-------------|
| 1.1 | Admin login | ActiveAdmin + Devise `AdminUser` | Visit `/admin`, sign in |
| 1.2 | Product CRUD (10+ real products) | `app/admin/products.rb` | Admin > Products > New / Edit / Delete |
| 1.3 | Product images | `has_one_attached :image`, admin form | Edit a product, upload an image |
| 1.4 | Edit About / Contact | `app/admin/site_pages.rb`, `SitePage` model, `/pages/:slug` | Admin > Pages > edit, then view `/pages/about-us` |
| 1.5 | Categories | `app/admin/categories.rb`, category drop-down on product form | Admin > Categories; assign on a product |
| 1.6 | Seed script | `db/seeds.rb` (102 products, 4 categories) | `bin/rails db:seed` |
| 2.1 | Front page | `products#index` (root) | `/` |
| 2.2 | Navigate by category | Navbar > Categories, `categories#show` | Click a category |
| 2.3 | Product page | `products#show` | Click a product |
| 2.4 | Filters (sale, new, recently updated) | `Product` scopes, buttons on front page | Click On sale / New / Recently updated |
| 2.5 | Pagination | Kaminari, 12 per page | Scroll to page links |
| 2.6 | Keyword + category search | `shared/_search_form`, `Product.matching` | Search "mango" with and without a category |
| 3.1.1 | Session cart | `CartItemsController#create`, `session[:cart]` | Click Add to cart |
| 3.1.2 | Edit quantity / remove | `CartItemsController#update` and `#destroy` | Cart page: Update and Remove are separate buttons |
| 3.1.3 | Checkout with province taxes | `CheckoutsController`, `Order.build_for`, `orders/_invoice` | Cart > Checkout, change province, Update taxes, Place order |
| 3.1.4 | Accounts (hashed passwords) | Devise `Customer` | Sign up / sign in / sign out |
| 3.1.5 | Saved address + province FK | `customers.province_id`, sign-up and account forms | Sign up, then Account |
| 3.2.1 | Past orders (customer and admin) | `orders#index`; Admin > Customers > show | My orders; admin customer page |
| 3.2.2 | Change order status | Admin > Orders (batch actions, Mark as shipped) | Needs Stripe (3.3.1) before it counts |
| 3.2.3 | Edit provincial tax rates | Admin > Provinces, seeded for all 13 | Edit a rate, check next checkout |
| 3.3.2 | Prices and taxes frozen on orders | `order_items.unit_price`, `orders.*_rate` and `*_amount` | Change a product price, old orders do not change |
| 4.1.3 | Breadcrumbs | `set_breadcrumbs` helper | Home > Category > Product |
| 4.1.4 | Partials | `app/views/shared`, `products/_product_card`, `orders/_invoice` | Show the folders |
| 4.1.5 | SCSS | `app/assets/stylesheets/application.scss` | Variables, nesting, mixin, @extend, operators |
| 4.1.6 | CSS framework | Bootstrap 5 (CDN): navbar, grid, cards | Resize the window |
| 4.2.1 | Validations | Every model in `app/models` | Submit bad data |
| 4.2.2 | One-to-many and many-to-many | category-products, order_items join, product_tags join | Show models |
| 4.2.3 | Custom flash + session | `flash: { success: ... }`, session cart | Add to cart |
| 4.2.4 | Image variants | `thumb` and `large` named variants on `Product` | Upload an image |
| 4.2.5 | Many-to-many in admin | Tags check boxes on the product form | Tick tags on a product |
| 5.2 | Active Storage | `has_one_attached` | Upload an image |

Not built yet: Stripe payments (3.3.1), deployment (5.6), Docker (5.7/5.8), Cypress (5.5), Rubocop clean-up (5.4),
cloud image storage (5.3), W3C validation (4.1.1), final polish and responsive check (4.1.2, 4.1.7), CI/CD or other extras (6.1).

Design note: Turbo Drive is switched off (`data-turbo="false"` on the body) so plain Rails forms and redirects behave
predictably. Customers sign in with their email address as the "username".
