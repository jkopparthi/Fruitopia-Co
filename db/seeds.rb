# Seeds for Fruitopia Co. Safe to run more than once.

# --- Admin account (change the password before deploying!) -------------------
AdminUser.find_or_create_by!(email: "admin@fruitopia.test") do |admin|
  admin.password = "password123"
  admin.password_confirmation = "password123"
end

# --- Provinces and territories with GST / PST / HST rates --------------------
# Rates are stored as fractions (0.05 = 5%).
PROVINCES = [
  [ "Alberta", "AB", 0.05, 0, 0 ],
  [ "British Columbia", "BC", 0.05, 0.07, 0 ],
  [ "Manitoba", "MB", 0.05, 0.07, 0 ],
  [ "New Brunswick", "NB", 0, 0, 0.15 ],
  [ "Newfoundland and Labrador", "NL", 0, 0, 0.15 ],
  [ "Northwest Territories", "NT", 0.05, 0, 0 ],
  [ "Nova Scotia", "NS", 0, 0, 0.14 ],
  [ "Nunavut", "NU", 0.05, 0, 0 ],
  [ "Ontario", "ON", 0, 0, 0.13 ],
  [ "Prince Edward Island", "PE", 0, 0, 0.15 ],
  [ "Quebec", "QC", 0.05, 0.09975, 0 ],
  [ "Saskatchewan", "SK", 0.05, 0.06, 0 ],
  [ "Yukon", "YT", 0.05, 0, 0 ]
].freeze

PROVINCES.each do |name, abbreviation, gst, pst, hst|
  province = Province.find_or_initialize_by(abbreviation: abbreviation)
  province.update!(name: name, gst_rate: gst, pst_rate: pst, hst_rate: hst) if province.new_record?
end

# --- Static pages ------------------------------------------------------------
SitePage.find_or_create_by!(slug: "about-us") do |page|
  page.title = "About Fruitopia Co."
  page.content = <<~TEXT
    Fruitopia Co. is a Winnipeg fruit business that started in 2025 with one idea: make exotic and seasonal fruit easy to get.

    We import dragon fruit, rambutan, mangosteen, lychee and other tropical favourites, and we pair them with the best seasonal fruit we can find each week.

    Try one of our mystery boxes for a surprise, send a fruit gift box to someone special, or subscribe and have fresh fruit arrive on a schedule.
  TEXT
end

SitePage.find_or_create_by!(slug: "contact") do |page|
  page.title = "Contact Us"
  page.content = <<~TEXT
    Questions about an order, a delivery, or a custom box? We would love to hear from you.

    Email: hello@fruitopia.example
    Phone: (204) 555-0142
    Location: Winnipeg, Manitoba

    Order pickup and local delivery are available across Winnipeg. Replies usually go out within one business day.
  TEXT
end

# --- Categories and tags -----------------------------------------------------
exotic = Category.find_or_create_by!(name: "Exotic Fruits") { |c| c.description = "Tropical fruits from around the world." }
seasonal = Category.find_or_create_by!(name: "Seasonal Fruits") { |c| c.description = "Local and imported fruit picked at its best." }
mystery = Category.find_or_create_by!(name: "Mystery Boxes") { |c| c.description = "A surprise selection of exotic and seasonal fruit." }
gifts = Category.find_or_create_by!(name: "Gift Boxes") { |c| c.description = "Beautifully packed fruit for birthdays, holidays and thank-yous." }

tags = %w[Organic Tropical Local Seasonal Gift\ Ready Kid\ Friendly].to_h do |name|
  [ name, Tag.find_or_create_by!(name: name) ]
end

# --- Products ----------------------------------------------------------------
# [name, price per kg, description, tag names]
EXOTIC = [
  [ "Dragon Fruit", 12.99, "Vivid pink skin with mildly sweet white flesh speckled with tiny crunchy black seeds.", %w[Tropical] ],
  [ "Rambutan", 14.49, "Hairy red shells hide a juicy, grape-like fruit with a floral sweetness.", %w[Tropical] ],
  [ "Mangosteen", 22.99, "The queen of fruits: snow-white segments that are tangy, sweet and fragrant.", %w[Tropical] ],
  [ "Lychee", 15.99, "Fresh lychees with rosy skin and translucent flesh that tastes like roses and pear.", %w[Tropical Kid\ Friendly] ],
  [ "Passion Fruit", 18.99, "Wrinkled purple shells filled with aromatic, tart pulp perfect for drinks and desserts.", %w[Tropical] ],
  [ "Ataulfo Mango", 7.99, "Creamy, fibre-free golden mangoes with a rich honey flavour.", %w[Tropical Kid\ Friendly] ],
  [ "Papaya", 5.99, "Soft orange flesh with a mellow sweetness that is great for breakfast bowls.", %w[Tropical] ],
  [ "Pink Guava", 9.99, "Fragrant guavas with pink flesh and a sweet, slightly musky taste.", %w[Tropical] ],
  [ "Starfruit", 11.49, "Waxy yellow fruit that slices into stars and tastes crisp and citrusy.", %w[Tropical Kid\ Friendly] ],
  [ "Pomelo", 6.49, "A giant, mild citrus with thick rind and sweet, juicy segments.", %w[Tropical] ],
  [ "Fuyu Persimmon", 8.99, "Crisp, honey-sweet persimmons that can be eaten like an apple.", %w[Seasonal] ],
  [ "Horned Melon", 13.49, "Spiky orange shell with lime-green jelly inside tasting like cucumber and banana.", %w[Tropical] ]
].freeze

SEASONAL = [
  [ "Honeycrisp Apples", 5.49, "Extra crisp, juicy apples with a sweet-tart snap, grown in Ontario orchards.", %w[Local Seasonal Kid\ Friendly] ],
  [ "Gala Apples", 4.49, "Mild, sweet apples with thin skin that kids love in lunch boxes.", %w[Local Seasonal Kid\ Friendly] ],
  [ "Bartlett Pears", 5.99, "Buttery, juicy pears that ripen to a sweet golden yellow.", %w[Seasonal] ],
  [ "Yellow Peaches", 7.99, "Sun-ripened peaches with fragrant, juicy flesh and a classic summer taste.", %w[Seasonal] ],
  [ "White Nectarines", 8.49, "Low-acid nectarines with delicate, honeyed white flesh.", %w[Seasonal] ],
  [ "Strawberries", 9.99, "Sweet, ruby-red berries picked ripe for snacking, baking and jam.", %w[Seasonal Local Kid\ Friendly] ],
  [ "Blueberries", 11.99, "Plump, antioxidant-rich blueberries with a bright, sweet flavour.", %w[Seasonal Organic] ],
  [ "Raspberries", 16.99, "Delicate, tangy-sweet raspberries that are lovely over yogurt.", %w[Seasonal Organic] ],
  [ "Bing Cherries", 14.99, "Deep red cherries with firm, juicy flesh and a rich sweetness.", %w[Seasonal] ],
  [ "Italian Plums", 6.99, "Dark purple plums that are great fresh or baked into tarts.", %w[Seasonal Local] ],
  [ "Apricots", 8.99, "Soft, velvety apricots with a sweet-tart flavour and floral aroma.", %w[Seasonal] ],
  [ "Cantaloupe", 3.99, "Sweet, fragrant orange melon that is refreshing on hot days.", %w[Seasonal] ],
  [ "Seedless Watermelon", 2.99, "Crisp, hydrating watermelon with no seeds to spit out.", %w[Seasonal Kid\ Friendly] ],
  [ "Red Seedless Grapes", 6.49, "Crunchy, sweet grapes sold by the kilogram, perfect for snacking.", %w[Seasonal Kid\ Friendly] ]
].freeze

PACKS = [
  { suffix: nil, unit: "kg", multiplier: 1.0, note: nil },
  { suffix: "Family Pack", unit: "pack", multiplier: 2.4, note: "Family pack of about 2.5 kg, sized for sharing at home." },
  { suffix: "Bulk Case", unit: "box", multiplier: 5.0, note: "Bulk case of about 5 kg for offices, restaurants and big gatherings." }
].freeze

# [name, price, unit, description, tag names]
BOXES = [
  [ mystery, "Tropical Mystery Box", 34.99, "A surprise selection of five tropical fruits chosen by our team each week.", %w[Tropical] ],
  [ mystery, "Berry Mystery Box", 29.99, "A mix of fresh berries and stone fruit in season, different every time.", %w[Seasonal] ],
  [ mystery, "Exotic Explorer Mystery Box", 39.99, "Rare fruits such as mangosteen, rambutan and horned melon in one adventurous box.", %w[Tropical] ],
  [ mystery, "Kids Fruit Surprise Box", 27.99, "Sweet, easy-to-eat fruit that kids enjoy, with a fun fruit fact card.", %w[Kid\ Friendly] ],
  [ mystery, "Chef's Choice Mystery Box", 44.99, "Premium fruit picked by our chef for baking, plating and cocktails.", %w[Seasonal] ],
  [ mystery, "Surprise Seasonal Box", 32.99, "The best local and imported seasonal fruit of the week, packed fresh.", %w[Seasonal Local] ],
  [ gifts, "Birthday Fruit Gift Box", 49.99, "A cheerful arrangement of fresh fruit with a birthday card, ready to give.", %w[Gift\ Ready] ],
  [ gifts, "Holiday Fruit Gift Basket", 59.99, "A festive basket of premium fruit wrapped for the holidays.", %w[Gift\ Ready] ],
  [ gifts, "Thank You Fruit Box", 39.99, "A thoughtful box of fresh fruit with a handwritten thank-you card.", %w[Gift\ Ready] ],
  [ gifts, "Get Well Soon Fruit Box", 44.99, "Vitamin-rich fruit to brighten someone's day, delivered with a get-well card.", %w[Gift\ Ready] ],
  [ gifts, "Diwali Celebration Gift Box", 54.99, "Fruit and festive packaging for Diwali celebrations with family and friends.", %w[Gift\ Ready] ],
  [ gifts, "Corporate Fruit Gift Box", 64.99, "An elegant fruit box for clients and teams, with optional custom card.", %w[Gift\ Ready] ]
].freeze

SIZES = [
  { suffix: "Small", multiplier: 1.0, note: "Small size, about 3 kg of fruit." },
  { suffix: "Large", multiplier: 1.6, note: "Large size, about 5 kg of fruit." }
].freeze

index = 0
save_product = lambda do |category:, name:, price:, unit:, description:, tag_names:|
  index += 1
  product = Product.find_or_initialize_by(name: name)
  next product unless product.new_record?

  # Spread creation dates out so the "new" and "recently updated" filters show different products.
  created = (index % 6).zero? ? 1.day.ago : (10 + (index % 40)).days.ago
  updated = (index % 7) == 1 ? 1.day.ago : created
  on_sale = (index % 5).zero?
  product.assign_attributes(
    category: category, description: description, price: price.round(2), unit: unit,
    stock_quantity: 20 + (index % 30), on_sale: on_sale, sale_price: on_sale ? (price * 0.85).round(2) : nil,
    active: true, created_at: created, updated_at: updated
  )
  product.tags = tag_names.map { |tag_name| tags.fetch(tag_name) }
  product.save!
  product
end

[ [ exotic, EXOTIC ], [ seasonal, SEASONAL ] ].each do |category, fruits|
  fruits.each do |fruit_name, price_per_kg, description, tag_names|
    PACKS.each do |pack|
      full_name = [ fruit_name, pack[:suffix] ].compact.join(" - ")
      full_description = [ description, pack[:note] ].compact.join(" ")
      save_product.call(category: category, name: full_name, price: price_per_kg * pack[:multiplier],
                        unit: pack[:unit], description: full_description, tag_names: tag_names)
    end
  end
end

BOXES.each do |category, box_name, price, description, tag_names|
  SIZES.each do |size|
    save_product.call(category: category, name: "#{box_name} - #{size[:suffix]}", price: price * size[:multiplier],
                      unit: "box", description: "#{description} #{size[:note]}", tag_names: tag_names)
  end
end

puts "Seeded #{Province.count} provinces, #{Category.count} categories, #{Product.count} products."

# --- Extra products and categories imported from the Fruityvice API ----------
require Rails.root.join("lib/fruityvice_importer")
FruityviceImporter.run
