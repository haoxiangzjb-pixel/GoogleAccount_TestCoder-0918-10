# Crystal class to manage a queue
class Crystal
  def initialize
    @queue = [] of Int32 | String | Float64 # Can hold different types
  end

  # Add an element to the back of the queue
  def enqueue(element)
    @queue << element
  end

  # Remove and return the front element of the queue
  def dequeue
    if @queue.empty?
      raise "Queue is empty"
    else
      @queue.shift
    end
  end

  # Return the front element without removing it
  def peek
    if @queue.empty?
      raise "Queue is empty"
    else
      @queue.first
    end
  end

  # Check if the queue is empty
  def empty?
    @queue.empty?
  end

  # Return the size of the queue
  def size
    @queue.size
  end

  # Display all elements in the queue
  def display
    puts @queue.inspect
  end
end

# Example usage:
# crystal_queue = Crystal.new
# crystal_queue.enqueue(10)
# crystal_queue.enqueue(20)
# crystal_queue.enqueue("Hello")
# crystal_queue.display # => [10, 20, "Hello"]
# puts crystal_queue.dequeue # => 10
# puts crystal_queue.size # => 2