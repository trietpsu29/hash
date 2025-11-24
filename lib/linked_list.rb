require_relative 'node'

class LinkedList
  attr_accessor :head, :tail, :size

  def initialize
    @head = nil
    @tail = nil
    @size = 0
  end

  def append(value)
    if @tail.nil?
      @head = Node.new(value)
      @tail = @head
    else
      @tail.next_node = Node.new(value)
      @tail = @tail.next_node
    end
    @size += 1
  end

  def find(value)
    p = @head
    i = 0
    until p.nil?
      return [i, p] if p.value[0] == value

      p = p.next_node
      i += 1
    end
    nil
  end

  def remove_at(index)
    return if head.nil? || index >= @size || index < 0

    if index == 0
      @head = @head.next_node
      @tail = nil if @head.nil?
    else
      p = at(index - 1)
      p.next_node = p.next_node.next_node
      @tail = p if index == @size - 1
    end
    @size -= 1
  end
end
