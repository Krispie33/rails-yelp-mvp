# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
puts "Cleaning database..."
Restaurant.destroy_all

puts "Creating restaurants..."

# Creating 5 restaurants
restaurants_data = [
  { name: "Epicure", address: "75008 Paris", phone_number: "01 43 59 12 12", category: "french" },
  { name: "Mamma Mia", address: "Brussels City Center", phone_number: "02 511 12 34", category: "italian" },
  { name: "Sushiran", address: "Antwerp South", phone_number: "03 234 56 78", category: "japanese" },
  { name: "The Great Wall", address: "Ghent Market", phone_number: "09 345 67 89", category: "chinese" },
  { name: "Frites Atelier", address: "The Hague", phone_number: "070 123 456", category: "belgian" }
]

restaurants_data.each do |attributes|
  restaurant = Restaurant.create!(attributes)
  puts "Created #{restaurant.name}"
end

puts "Finished! Created #{Restaurant.count} restaurants."
