#/controllers/concerns/post_concern.rb
require 'net/http'
require 'json'

module PostConcern
  extend ActiveSupport::Concern

  def fetch_posts(user)
    posts = PostService.call
    Post.sync_posts_data(posts, user)
    uri = URI('https://jsonplaceholder.typicode.com/posts')

    response = Net::HTTP.get(uri)
    JSON.parse(response)
  end
end