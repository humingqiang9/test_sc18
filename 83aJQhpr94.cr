# Crystal code example demonstrating usage of Shards (Crystal's package manager)
#
# To use this code:
# 1. Create a shard.yml file in your project root
# 2. Add dependencies to shard.yml
# 3. Run `shards install` to install dependencies
# 4. Run this code with `crystal run 83aJQhpr94.cr`

# This example shows how to use the JSON module which is part of Crystal's standard library
require "json"

# Example of what you would do in a real project using external shards
# require "some_external_shard"  # This would be added after installing a shard

# Sample data structure
data = {
  "project" => "Crystal Shards Example",
  "language" => "Crystal",
  "package_manager" => "Shards"
}

# Convert to JSON to demonstrate standard library usage
json_output = data.to_json

puts "Crystal code using standard library modules:"
puts json_output

# Example function that would use external shards in a real application
def demonstrate_shards_usage
  puts "\nThis function would use external shards if they were installed."
  puts "To use shards:"
  puts "1. Add dependencies to shard.yml"
  puts "2. Run 'shards install'"
  puts "3. Require the shard in your code with 'require \"shard_name\"'"
end

demonstrate_shards_usage

puts "\nShards (Crystal's package manager) allows you to:"
puts "- Manage dependencies in shard.yml"
puts "- Install, update, and list project dependencies"
puts "- Create and publish your own shards"