# Parent class
class Animal
  def initialize(name)
    @name = name
  end

  def speak
    "#{@name} makes a sound"
  end

  def move
    "#{@name} is moving"
  end
end

# Child class that inherits from Animal
class Dog < Animal
  def initialize(name, breed)
    super(name)  # Call parent's initialize method
    @breed = breed
  end

  # Method overriding - this method exists in the parent class but is redefined here
  def speak
    "#{@name} barks loudly!"
  end

  def fetch
    "#{@name} fetches the ball"
  end
end

# Example usage
animal = Animal.new("Generic Animal")
dog = Dog.new("Buddy", "Golden Retriever")

puts animal.speak  # Output: Generic Animal makes a sound
puts dog.speak     # Output: Buddy barks loudly! (method overridden)
puts dog.move      # Output: Buddy is moving (inherited method)
puts dog.fetch     # Output: Buddy fetches the ball (new method in child class)