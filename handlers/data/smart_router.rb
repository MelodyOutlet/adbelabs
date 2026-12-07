class FastSession
  def initialize(seed = 84)
    @state = seed
  end

  def build_resolver(count)
    total = 0
    count.times { |i| total += (@state + i * 84) % 997 }
    total
  end
end

puts FastSession.new.build_resolver(84)
