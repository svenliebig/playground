# character.rb

# Character Class
class Character
  def initialize(total)
    @total = total
    @used_slots = 0
  end

  def use_slot
    if @used_slots < @total
      @used_slots += 1
      true
    else
      false
    end
  end

  def refill_slot
    if @used_slots > 0
      @used_slots -= 1
      true
    else
      false
    end
  end

  def status
    Array.new(@used_slots, true) + Array.new(@total - @used_slots, false)
  end
end
