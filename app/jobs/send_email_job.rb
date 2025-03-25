class SendEmailJob < ApplicationJob
  queue_as :default

  def perform(post, user)
    @post = post
    @user = user

    UserMailer.welcome_email(@post, @user).deliver_now
    # Do something later
  end
end
