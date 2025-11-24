require_relative 'lib/hash_set'
require_relative 'lib/hash_map'

def menu
  puts 'Choose data structure:'
  puts '1. HashSet'
  puts '2. HashMap'
  print '> '
  gets.chomp
end

def set_menu(set)
  loop do
    puts "\nHashSet Menu:"
    puts '1. Add key'
    puts '2. Check key'
    puts '3. Remove key'
    puts '4. Show all keys'
    puts '5. Clear'
    puts '6. Exit'
    print '> '
    choice = gets.chomp

    case choice
    when '1'
      print 'Enter key: '
      key = gets.chomp
      set.set(key)
      puts "Added #{key}"
    when '2'
      print 'Enter key: '
      key = gets.chomp
      puts set.has?(key) ? 'Exists' : 'Not found'
    when '3'
      print 'Enter key: '
      key = gets.chomp
      removed = set.remove(key)
      puts removed ? "Removed #{removed}" : 'Not found'
    when '4'
      p set.keys
    when '5'
      set.clear
      puts 'Cleared'
    when '6'
      break
    else
      puts 'Invalid choice'
    end
  end
end

def map_menu(map)
  loop do
    puts "\nHashMap Menu:"
    puts '1. Add/Update key-value'
    puts '2. Get value by key'
    puts '3. Check key'
    puts '4. Remove key'
    puts '5. Show all entries'
    puts '6. Clear'
    puts '7. Exit'
    print '> '
    choice = gets.chomp

    case choice
    when '1'
      print 'Enter key: '
      key = gets.chomp
      print 'Enter value: '
      value = gets.chomp
      map.set(key, value)
      puts "Set #{key} => #{value}"
    when '2'
      print 'Enter key: '
      key = gets.chomp
      val = map.get(key)
      puts val.nil? ? 'Not found' : "Value: #{val}"
    when '3'
      print 'Enter key: '
      key = gets.chomp
      puts map.has?(key) ? 'Exists' : 'Not found'
    when '4'
      print 'Enter key: '
      key = gets.chomp
      removed = map.remove(key)
      puts removed.nil? ? 'Not found' : "Removed value: #{removed}"
    when '5'
      p map.entries
    when '6'
      map.clear
      puts 'Cleared'
    when '7'
      break
    else
      puts 'Invalid choice'
    end
  end
end

choice = menu
if choice == '1'
  set = HashSet.new
  set_menu(set)
elsif choice == '2'
  map = HashMap.new
  map_menu(map)
else
  puts 'Invalid choice'
end
