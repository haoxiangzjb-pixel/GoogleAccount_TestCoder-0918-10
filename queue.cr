# Crystal class for managing a queue
class Crystal
  @queue : Array(String | Int32 | Float64 | Bool)

  def initialize
    @queue = [] of String | Int32 | Float64 | Bool
  end

  # Add an item to the back of the queue
  def enqueue(item : String | Int32 | Float64 | Bool)
    @queue << item
  end

  # Remove and return the item from the front of the queue
  def dequeue
    if @queue.empty?
      raise "Queue is empty"
    else
      @queue.shift
    end
  end

  # Return the item at the front of the queue without removing it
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

  # Get the size of the queue
  def size
    @queue.size
  end

  # Display the queue contents
  def display
    @queue
  end
end

# Example usage:
# queue = Crystal.new
# queue.enqueue("first")
# queue.enqueue("second")
# queue.enqueue(42)
# puts queue.dequeue # => "first"
# puts queue.peek    # => "second"
# puts queue.size    # => 2