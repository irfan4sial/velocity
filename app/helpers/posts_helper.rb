module PostsHelper

  def get_users
    User.where(id: [1,2])
  end
end
