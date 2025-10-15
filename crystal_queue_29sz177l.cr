# Crystal class for managing a queue
class Crystal
  @queue = [] of String

  # Initialize the Crystal queue
  def initialize
    @queue = [] of String
  end

  # Add an element to the back of the queue
  def enqueue(element : String)
    @queue << element
  end

  # Remove and return the front element of the queue
  def dequeue : String?
    @queue.shift
  end

  # Return the front element without removing it
  def front : String?
    @queue.first?
  end

  # Check if the queue is empty
  def empty? : Bool
    @queue.empty?
  end

  # Get the size of the queue
  def size : Int32
    @queue.size
  end

  # Clear all elements from the queue
  def clear
    @queue.clear
  end

  # Peek at the front element (alias for front)
  def peek : String?
    front
  end

  # String representation of the queue
  def to_s
    "Crystal Queue: #{@queue}"
  end
end

# Example usage
if __FILE__ == $0
  crystal = Crystal.new
  crystal.enqueue("first")
  crystal.enqueue("second")
  crystal.enqueue("third")
  
  puts "Queue size: #{crystal.size}"
  puts "Front element: #{crystal.front}"
  puts "Dequeue element: #{crystal.dequeue}"
  puts "Queue after dequeue: #{crystal}"
  puts "Is empty: #{crystal.empty?}"
end