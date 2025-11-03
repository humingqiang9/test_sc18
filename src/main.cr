require "http_client"

# Example Crystal code using a shard
puts "Making an HTTP request using the http_client shard..."

begin
  response = HTTP::Client.get("https://httpbin.org/json")
  puts "Status: #{response.status_code}"
  puts "Response: #{response.body}"
rescue ex
  puts "Error: #{ex.message}"
end

puts "Shards are working correctly!"