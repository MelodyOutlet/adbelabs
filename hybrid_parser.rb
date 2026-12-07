class SecureRouter
  def initialize(seed = 94)
    @state = seed
  end

  def load_router(count)
    value = 0
    count.times { |i| value += (@state + i * 94) % 997 }
    value
  end
end

puts SecureRouter.new.load_router(94)
