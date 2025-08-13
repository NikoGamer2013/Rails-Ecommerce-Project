require 'faker'

# Create admin user
admin = User.find_or_create_by(username: 'admin') do |user|
  user.email = 'admin@gamehub.com'
  user.password = 'admin123'
end

puts "Created admin user: #{admin.username}"

# Create sample products
products_data = [
  {
    title: 'The Legend of Zelda: Tears of the Kingdom',
    price: 79.99,
    platform: 'Nintendo Switch',
    condition: 'New',
    stock: 15,
    description: 'An epic adventure awaits in the kingdom of Hyrule. Explore vast landscapes and uncover mysteries in this critically acclaimed sequel.',
    category: 'Adventure',
    image_url: 'https://example.com/zelda.jpg'
  },
  {
    title: 'PlayStation 5 Console',
    price: 629.99,
    platform: 'PS5',
    condition: 'New',
    stock: 5,
    description: 'Experience lightning-fast loading with an ultra-high-speed SSD, deeper immersion with support for haptic feedback.',
    category: 'Console',
    image_url: 'https://example.com/ps5.jpg'
  },
  {
    title: 'FIFA 24',
    price: 69.99,
    platform: 'Multi-Platform',
    condition: 'New',
    stock: 20,
    description: 'The worlds game returns with unparalleled authenticity. Experience the emotion of football with improved gameplay.',
    category: 'Sports',
    image_url: 'https://example.com/fifa24.jpg'
  },
  {
    title: 'Xbox Wireless Controller',
    price: 74.99,
    platform: 'Xbox Series X/S',
    condition: 'New',
    stock: 12,
    description: 'Experience enhanced comfort and control with the Xbox Wireless Controller featuring a sleek, streamlined design.',
    category: 'Accessories',
    image_url: 'https://example.com/xbox_controller.jpg'
  },
  {
    title: 'Cyberpunk 2077',
    price: 39.99,
    platform: 'PC',
    condition: 'Used',
    stock: 8,
    description: 'An open-world, action-adventure story set in Night City, a megalopolis obsessed with power, glamour and body modification.',
    category: 'RPG',
    image_url: 'https://example.com/cyberpunk.jpg'
  }
]

# Add more products using Faker
15.times do
  products_data << {
    title: Faker::Game.title,
    price: Faker::Commerce.price(range: 19.99..99.99),
    platform: Product::PLATFORMS.sample,
    condition: ['New', 'Used'].sample,
    stock: Faker::Number.between(from: 0, to: 25),
    description: Faker::Lorem.paragraph(sentence_count: 3),
    category: Product::CATEGORIES.sample,
    image_url: "https://example.com/#{Faker::Lorem.word}.jpg"
  }
end

products_data.each do |product_data|
  Product.find_or_create_by(title: product_data[:title]) do |product|
    product.assign_attributes(product_data)
  end
end

puts "Created #{Product.count} products"