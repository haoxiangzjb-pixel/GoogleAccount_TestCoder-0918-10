require "json"

# A simple example that uses JSON functionality from the shard
class Person
  JSON.mapping({
    name: String,
    age: Int32,
    email: String
  })
end

# Create a sample person
person = Person.from_json(%({"name": "John Doe", "age": 30, "email": "john@example.com"}))

# Output the person's information
puts "Name: #{person.name}"
puts "Age: #{person.age}"
puts "Email: #{person.email}"

# Convert back to JSON
json_string = person.to_json
puts "JSON representation: #{json_string}"

# Example of using Crystal's standard library as well
puts "Current time: #{Time.local}"