# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
puts "Cleaning…"
Restaurant.destroy_all

puts "Creating…"
Restaurant.create!(name: "Dishoom",  address: "7 Boundary St, London", phone_number: "020 7420 9320", category: "chinese")
Restaurant.create!(name: "Pizza East", address: "56A Shoreditch High St", phone_number: "020 7739 0000", category: "italian")
Restaurant.create!(name: "Chez Gladines", address: "Paris", phone_number: "01 42 00 00 00", category: "french")
Restaurant.create!(name: "Sushi Samba", address: "Heron Tower, London", phone_number: "020 3640 7330", category: "japanese")
Restaurant.create!(name: "Frituur", address: "Brussels", phone_number: "02 555 0000", category: "belgian")
puts "Done: #{Restaurant.count}"
