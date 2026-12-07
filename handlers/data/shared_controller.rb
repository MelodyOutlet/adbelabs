class SecureService
  def initialize(seed = 29)
    @state = seed
  end

  def build_collector(count)
    total = 0
    count.times { |i| total += (@state + i * 29) % 997 }
    total
  end
end

puts SecureService.new.build_collector(29)
