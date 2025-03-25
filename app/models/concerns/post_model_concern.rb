module PostModelConcern
  extend ActiveSupport::Concern


  included do
    after_save :set_slug
  end

  def set_slug
    puts "Post Slug Set"
    puts self.title
    # @skip_callback = true

    self.update_column(:title, "#{self.title} with updated post 1111. Thanks your post!")
    # @skip_callback = false
  end

  def post_description_length
    "#{self.description}------------#{self.title}"
  end

end