require "net/http"
require "json"

# Imports fruit from the free Fruityvice API (https://www.fruityvice.com/api/fruit/all).
#
# - Each fruit becomes a Product (skipped if a product with that name already exists).
# - Categories come from the API's botanical "family" when at least MIN_FAMILY_SIZE fruits share it;
#   all other fruit goes into the existing "Exotic Fruits" category.
# - The API has no prices, so the store sets one based on the fruit's calories.
class FruityviceImporter
  API_URL = URI("https://www.fruityvice.com/api/fruit/all")
  MIN_FAMILY_SIZE = 5
  DEFAULT_CATEGORY = "Exotic Fruits"

  def self.run
    new.run
  end

  def run
    fruits = fetch_fruits
    return 0 if fruits.empty?

    big_families = fruits.group_by { |fruit| fruit["family"] }
                         .select { |_family, list| list.size >= MIN_FAMILY_SIZE }
                         .keys
    created = fruits.count { |fruit| import(fruit, big_families) }
    puts "Fruityvice: imported #{created} new products from #{fruits.size} fruits."
    created
  end

  private

  def fetch_fruits
    response = Net::HTTP.start(API_URL.host, API_URL.port, use_ssl: true, open_timeout: 5, read_timeout: 15) do |http|
      http.get(API_URL.request_uri, "User-Agent" => "FruitopiaCo/1.0", "Accept" => "application/json")
    end
    raise "HTTP #{response.code}" unless response.is_a?(Net::HTTPSuccess)

    data = JSON.parse(response.body)
    data.is_a?(Array) ? data : []
  rescue StandardError => e
    warn "Fruityvice import skipped: #{e.message}"
    []
  end

  def import(fruit, big_families)
    name = fruit["name"].to_s.strip
    return false if name.blank? || Product.exists?(name: name)

    nutrition = fruit.fetch("nutritions", {})
    Product.create!(
      category: category_for(fruit, big_families),
      name: name,
      description: describe(fruit, nutrition),
      price: price_for(nutrition),
      unit: "kg",
      stock_quantity: 15 + (fruit["id"].to_i % 20),
      on_sale: false,
      active: true
    )
    true
  rescue ActiveRecord::RecordInvalid => e
    warn "Fruityvice: skipped #{name}: #{e.message}"
    false
  end

  def category_for(fruit, big_families)
    family = fruit["family"].to_s
    if big_families.include?(family)
      Category.find_or_create_by!(name: family) do |category|
        category.description = "Fruit from the #{family} botanical family."
      end
    else
      Category.find_or_create_by!(name: DEFAULT_CATEGORY)
    end
  end

  def describe(fruit, nutrition)
    "Fresh #{fruit['name']}, from the #{fruit['family']} family (genus #{fruit['genus']}). " \
      "Per 100 g: #{nutrition['calories']} kcal, #{nutrition['sugar']} g sugar, " \
      "#{nutrition['carbohydrates']} g carbohydrates, #{nutrition['protein']} g protein, #{nutrition['fat']} g fat."
  end

  def price_for(nutrition)
    (3 + (nutrition["calories"].to_f / 12.0)).round(2)
  end
end
