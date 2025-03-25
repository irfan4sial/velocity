class PostsController < ApplicationController

  include AuthenticatableConcern
  include PostConcern

  before_action :require_post_status, only: [:index]

  def index
    @user = User.first
    fetch_posts(@user)
    @posts = Post.recent
    respond_to do |format|
      format.html
    end
  end

  def new
    @post = Post.new
  end

  def change
    @post = Post.new(change_post_params)

    if @post.save
      redirect_to @post, notice: 'Post was successfully created.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def create
    @post = Post.new(post_params)

    if @post.save
      SendEmailJob.perform_later(@post, User.last)
      redirect_to @post, notice: 'Post was successfully created.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @post = Post.find(params[:id])
  end

  def edit
    @post = Post.find(params[:id])
  end


  private

  def post_params
    params.require(:post).permit(:title, :description, :user_id)
  end

  def change_post_params
    params.permit(:title, :description, :user_id)
  end

  def require_post_status
    puts "Require Post Status"
  end


end
