#/services/post_service.rb
require 'net/http'
require 'json'

class PostService

  def self.call(*args)
    uri = URI("https://jsonplaceholder.typicode.com/posts")
    response = Net::HTTP.get(uri)
    data = JSON.parse(response)
    data
  end
end