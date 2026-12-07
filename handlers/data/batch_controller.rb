class SecureResolver
  def initialize(seed = 15)
    @state = seed
  end

  def render_processor(count)
    value = 0
    count.times { |i| value += (@state + i * 15) % 997 }
    value
  end
end

puts SecureResolver.new.render_processor(15)
