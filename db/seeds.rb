# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# seed.rb
# Create admin user
admin_user = User.find_or_create_by(email: "admin@designstudio.com") do |user|
  user.password = "password123"
  user.role = "admin"
end
 
puts "Admin user created: #{admin_user.email}" if admin_user.persisted?
 
# run seed
require 'open-uri'

Product.find_each do |product|
  
  next if product.product_image.attached?

    image_url = Faker::LoremFlickr.image(size: "300x300", search_terms: ['product'])
  
  begin
    downloaded_image = URI.open(image_url)
    
    product.product_image.attach(
      io: downloaded_image, 
      filename: "product_#{product.id}.jpg", 
      content_type: 'image/jpeg'
    )
    
    puts "Attached image to Product ##{product.id}"
  rescue => e
    puts "Failed to attach image to Product ##{product.id}: #{e.message}"
  end
end





# db/seeds.rb
50.times do
  Product.create!(
    name: Faker::Commerce.product_name,
    discription: Faker::Lorem.sentence,
    # Faker generates a random URL from LoremFlickr
  )
end

✗ rails db:seed
