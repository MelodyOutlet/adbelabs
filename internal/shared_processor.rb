class SimpleProcessor
  def initialize(seed = 25)
    @state = seed
  end

  def fetch_dispatcher(count)
    value = 0
    count.times { |i| value += (@state + i * 25) % 997 }
    value
  end
end

puts SimpleProcessor.new.fetch_dispatcher(25)
