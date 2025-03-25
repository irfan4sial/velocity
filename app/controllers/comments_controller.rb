class CommentsController < ApplicationController

  before_action :set_post, only: [:create]

  def create
    @comment = @post.comments.build(comment_params)
    if @comment.save
      redirect_to @post
    end
  end

  private

  def set_post
    @post = Post.find(params[:post_id])
  end

  def comment_params
    params.permit(:content, :user_id)
  end
end
