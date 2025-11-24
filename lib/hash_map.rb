require_relative 'linked_list'

class HashMap
  attr_accessor :load_factor, :capacity, :size, :buckets, :keys, :values

  def initialize(load_factor = 0.75, capacity = 16)
    @load_factor = load_factor
    @capacity = capacity
    @size = 0
    @buckets = Array.new(@capacity) { LinkedList.new }
    @keys = []
    @values = []
  end

  def hash(key)
    hash_code = 0
    prime_number = 31

    key.each_char { |char| hash_code = (prime_number * hash_code) + char.ord }

    hash_code % @capacity
  end

  def set(key, value)
    hash_code = hash(key)
    bucket = @buckets[hash_code]
    p = bucket.find(key)
    if p.nil?
      bucket.append([key, value])
      @keys << key
      @values << value
      @size += 1
      resize if @size > @capacity * @load_factor
    else
      values[values.index(p[1].value[1])] = value
      p[1].value[1] = value
    end
  end

  def get(key)
    hash_code = hash(key)
    bucket = @buckets[hash_code]
    p = bucket.find(key)
    return nil if p.nil?

    p[1].value[1]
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
    @values.delete_at(keys.index(key))
    @keys.delete(key)

    p[1].value[1]
  end

  def clear
    @buckets = Array.new(@capacity) { LinkedList.new }
    @keys = []
    @values = []
    @size = 0
  end

  def entries
    res = []

    @keys.each_with_index do |v, i|
      res << [v, @values[i]]
    end
    res
  end

  def resize
    @capacity *= 2
    keys = @keys
    values = @values
    clear
    keys.each_with_index do |v, i|
      set(v, values[i])
    end
  end
end
