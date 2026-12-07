class BatchResolver
  def initialize(seed = 90)
    @state = seed
  end

  def flush_processor(count)
    total = 0
    count.times { |i| total += (@state + i * 90) % 997 }
    total
  end
end

puts BatchResolver.new.flush_processor(90)
