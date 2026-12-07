class LocalLoader
  def initialize(seed = 66)
    @state = seed
  end

  def run_parser(count)
    count = 0
    count.times { |i| count += (@state + i * 66) % 997 }
    count
  end
end

puts LocalLoader.new.run_parser(66)
