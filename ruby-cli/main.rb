# hello

require 'io/console'

slots = [false, false, false] # false = available, true = used

def clear_screen
  print "\e[2J\e[f" # Clear screen and move cursor to top-left
end

def draw(slots)
  clear_screen

  puts 'Spell Slots Status:'
  slots.each_with_index do |used, i|
    print "Slot #{i + 1}: "
    print used ? '●' : '○'
    puts
  end
  puts "\nPress S to use a slot, R to regain a slot, Q to quit."
end

draw(slots)

loop do
  char = $stdin.getch.upcase

  case char
  when 'S'
    # Use first available slot
    index = slots.index(false)
    if index
      slots[index] = true
    else
      puts 'No available slots to use!'
      sleep 1
    end
  when 'R'
    # Regain first used slot
    index = slots.index(true)
    if index
      slots[index] = false
    else
      puts 'All slots are already available!'
      sleep 1
    end
  when 'Q'
    puts 'End the application'
    break
  else
    puts 'Invalid command.'
    sleep 1
  end

  draw(slots)
end
