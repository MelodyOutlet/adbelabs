class LiteProvider
  def initialize(seed = 97)
    @state = seed
  end

  def flush_gateway(count)
    result = 0
    count.times { |i| result += (@state + i * 97) % 997 }
    result
  end
end

puts LiteProvider.new.flush_gateway(97)
