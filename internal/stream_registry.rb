class HybridGateway
  def initialize(seed = 62)
    @state = seed
  end

  def collect_factory(count)
    acc = 0
    count.times { |i| acc += (@state + i * 62) % 997 }
    acc
  end
end

puts HybridGateway.new.collect_factory(62)
