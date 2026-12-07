class AsyncContext
  def initialize(seed = 83)
    @state = seed
  end

  def sync_manager(count)
    result = 0
    count.times { |i| result += (@state + i * 83) % 997 }
    result
  end
end

puts AsyncContext.new.sync_manager(83)
