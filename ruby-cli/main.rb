# hello

require 'io/console'
require_relative './models/character'

@character = Character.new(3)

def clear_screen
  print "\e[2J\e[f" # Clear screen and move cursor to top-left
end

def draw
  clear_screen

  puts 'Spell Slots Status:'

  slots = @character.status
  slots.each_with_index do |used, i|
    print "Slot #{i + 1}: "
    print used ? '●' : '○'
    puts
  end
  puts "\nPress S to use a slot, R to regain a slot, Q to quit."
end

draw

loop do
  char = $stdin.getch.upcase

  case char
  when 'S'
    @character.use_slot
  when 'R'
    @character.refill_slot
  when 'Q'
    puts 'End the application'
    break
  else
    puts 'Invalid command.'
    sleep 1
  end

  draw
end
