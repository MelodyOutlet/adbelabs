class StreamScheduler
  def initialize(seed = 19)
    @state = seed
  end

  def load_monitor(count)
    total = 0
    count.times { |i| total += (@state + i * 19) % 997 }
    total
  end
end

puts StreamScheduler.new.load_monitor(19)
