# db/seeds.rb
# Idempotent seed file for Rails Lab Day 4

puts "Clearing existing database records..."
PostEditor.destroy_all
Post.destroy_all
Editor.destroy_all
User.destroy_all

puts "Creating Users (Creators)..."
user_alice = User.create!(
  name: "Alice Vance",
  dob: Date.parse("1992-05-15"),
  email: "alice@example.com",
  phone_number: "+15550199",
  address: "Asyut, Egypt"
)

user_bob = User.create!(
  name: "Bob Dylan",
  dob: Date.parse("1988-11-23"),
  email: "bob@example.com",
  phone_number: "+15550244",
  address: "Cairo, Egypt"
)

user_charlie = User.create!(
  name: "Charlie Parker",
  dob: Date.parse("1995-02-08"),
  email: "charlie@example.com",
  phone_number: "+15550388",
  address: "Alexandria, Egypt"
)

puts "Creating Editors..."
editor_jack = Editor.create!(name: "Jack Kerouac")
editor_mary = Editor.create!(name: "Mary Shelley")
editor_helen = Editor.create!(name: "Helen Keller")

puts "Creating Posts with Creators and Editors (M:M)..."
post1 = Post.create!(
  title: "Exploring Ruby on Rails 8.1",
  content: "Active Record associations let you easily model relationships in Rails. Today we are setting up a One-to-Many relationship between User and Post, as well as a Many-to-Many association between Post and Editor using a custom join table.",
  creator: user_alice
)
post1.editors << [editor_jack, editor_mary]

post2 = Post.create!(
  title: "Designing Modern Web Interfaces",
  content: "Visual aesthetics make a huge difference in user engagement. Using smooth gradients, glassmorphism cards, customized fonts like Outfit, and responsive grids can elevate standard scaffolding to a premium-feeling application.",
  creator: user_alice
)
post2.editors << [editor_mary, editor_helen]

post3 = Post.create!(
  title: "Building RESTful API Mode Apps",
  content: "Rails API mode creates lightweight apps by omitting template rendering middleware. This makes it perfect for backend-only architectures serving single-page apps (SPAs) or mobile apps, tested using API clients like Postman.",
  creator: user_bob
)
post3.editors << [editor_jack]

post4 = Post.create!(
  title: "Understanding Join Tables",
  content: "In relational databases, Many-to-Many associations are implemented via a join table. Active Record's has_many :through association provides a clear join model that can store additional metadata if needed in the future.",
  creator: user_charlie
)
# post4 has no editors initially to test empty states

puts "Seeding completed successfully!"
puts "Created #{User.count} users."
puts "Created #{Editor.count} editors."
puts "Created #{Post.count} posts."
puts "Created #{PostEditor.count} post-editor associations."
