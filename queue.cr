# A simple queue implementation in Crystal
class CrystalQueue(T)
  @data = [] of T

  # Add an element to the back of the queue
  def enqueue(element : T)
    @data << element
  end

  # Remove and return the front element of the queue
  def dequeue : T?
    @data.shift
  end

  # Return the front element without removing it
  def front : T?
    @data.first?
  end

  # Check if the queue is empty
  def empty? : Bool
    @data.empty?
  end

  # Get the size of the queue
  def size : Int32
    @data.size
  end

  # Clear all elements from the queue
  def clear
    @data.clear
  end

  # Peek at the front element (alias for front)
  def peek : T?
    front
  end

  # String representation of the queue
  def to_s
    "CrystalQueue#{@data}"
  end
end

# Example usage
if __FILE__ == $0
  queue = CrystalQueue(Int32).new
  queue.enqueue(1)
  queue.enqueue(2)
  queue.enqueue(3)
  
  puts "Queue size: #{queue.size}"
  puts "Front element: #{queue.front}"
  puts "Dequeue element: #{queue.dequeue}"
  puts "Queue after dequeue: #{queue}"
  puts "Is empty: #{queue.empty?}"
end