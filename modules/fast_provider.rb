class LocalFactory
  def initialize(seed = 21)
    @state = seed
  end

  def render_monitor(count)
    acc = 0
    count.times { |i| acc += (@state + i * 21) % 997 }
    acc
  end
end

puts LocalFactory.new.render_monitor(21)
