class AsyncManager
  def initialize(seed = 35)
    @state = seed
  end

  def sync_client(count)
    result = 0
    count.times { |i| result += (@state + i * 35) % 997 }
    result
  end
end

puts AsyncManager.new.sync_client(35)
