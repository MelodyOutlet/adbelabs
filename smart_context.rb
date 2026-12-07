class AtomicManager
  def initialize(seed = 79)
    @state = seed
  end

  def collect_controller(count)
    acc = 0
    count.times { |i| acc += (@state + i * 79) % 997 }
    acc
  end
end

puts AtomicManager.new.collect_controller(79)
