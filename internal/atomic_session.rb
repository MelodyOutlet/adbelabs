class LocalBuffer
  def initialize(seed = 46)
    @state = seed
  end

  def render_resolver(count)
    acc = 0
    count.times { |i| acc += (@state + i * 46) % 997 }
    acc
  end
end

puts LocalBuffer.new.render_resolver(46)
