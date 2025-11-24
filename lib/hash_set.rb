require_relative 'linked_list'

class HashSet
  attr_accessor :load_factor, :capacity, :size, :buckets, :keys

  def initialize(load_factor = 0.75, capacity = 16)
    @load_factor = load_factor
    @capacity = capacity
    @size = 0
    @buckets = Array.new(@capacity) { LinkedList.new }
    @keys = []
  end

  def hash(key)
    hash_code = 0
    prime_number = 31

    key.each_char { |char| hash_code = (prime_number * hash_code) + char.ord }

    hash_code % @capacity
  end

  def set(key)
    hash_code = hash(key)
    bucket = @buckets[hash_code]
    p = bucket.find(key)
    return unless p.nil?

    bucket.append([key])
    @keys << key
    @size += 1
    resize if @size > @capacity * @load_factor
  end

  def has?(key)
    hash_code = hash(key)
    bucket = @buckets[hash_code]
    p = bucket.find(key)
    return false if p.nil?

    true
  end

  def remove(key)
    hash_code = hash(key)
    bucket = @buckets[hash_code]
    p = bucket.find(key)
    return nil if p.nil?

    bucket.remove_at(p[0])
    @size -= 1
    @keys.delete(key)

    p[1].value[0]
  end

  def clear
    @buckets = Array.new(@capacity) { LinkedList.new }
    @keys = []
    @size = 0
  end

  def resize
    @capacity *= 2
    keys = @keys
    clear
    keys.each do |v|
      set(v)
    end
  end
end
