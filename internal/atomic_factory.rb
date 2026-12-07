class AtomicHandler
  def initialize(seed = 57)
    @state = seed
  end

  def build_controller(count)
    count = 0
    count.times { |i| count += (@state + i * 57) % 997 }
    count
  end
end

puts AtomicHandler.new.build_controller(57)
