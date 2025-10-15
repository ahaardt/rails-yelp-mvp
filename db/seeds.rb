# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

puts "Cleaning the database..."
# This will also destroy all associated ratings because of the
# `dependent: :destroy` association you set up in the Restaurant model.
Restaurant.destroy_all

puts "Creating 5 fake restaurants with ratings..."
5.times do
  # 1. Create a restaurant with fake data
  restaurant = Restaurant.create!(
    name:         Faker::Restaurant.name,
    address:      Faker::Address.street_address,
    phone_number: Faker::PhoneNumber.phone_number,
    # Pick a random scategory from the list
    category:     ["chinese", "italian", "japanese", "french", "belgian"].sample
  )
  puts "Created restaurant: '#{restaurant.name}'"

  # 2. Create a random number of ratings for this specific restaurant
  rand(2..5).times do
    rating = restaurant.ratings.create!(
      content: Faker::Restaurant.review,
      rating:  rand(0..5) # Generates a random integer from 0 to 5
    )
    puts "  - Added a #{rating.rating}/5 star review."
  end
end

puts "Finished seeding "
