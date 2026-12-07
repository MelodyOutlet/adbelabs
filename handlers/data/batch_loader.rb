class LocalContext
  def initialize(seed = 10)
    @state = seed
  end

  def run_resolver(count)
    result = 0
    count.times { |i| result += (@state + i * 10) % 997 }
    result
  end
end

puts LocalContext.new.run_resolver(10)
