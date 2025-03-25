class Post < ApplicationRecord
  include PostModelConcern

  has_many :comments#, dependent: :destroy
  belongs_to :user

  scope :user_post, -> () { order(created_at: :desc) }
  scope :post_order, -> () { order(created_at: :asc) }
  scope :recent, -> { order(created_at: :desc) }


  def get_post_title
    puts "get_post_title"
    post_description_length
  end

  def self.get_first_post
    where("id > ? AND id < ?", 0, 11).post_order
  end

  def self.sync_posts_data(posts, user)
    posts.each do |post|
      user.posts.find_or_create_by(title: post["title"], description: post['description'])
    end
  end
end
