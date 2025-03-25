class AddUserIdPosts < ActiveRecord::Migration[8.0]
  def change
    add_column :posts, :user_id, :integer, null: true
    add_column :comments, :user_id, :integer, null: true
  end
end
