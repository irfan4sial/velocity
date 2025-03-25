class UserMailer < ApplicationMailer
  default from: 'no-reply@devvalz.com'

  def welcome_email(post, user)
    @post = post
    @user = user
    mail(
      to: @user.email,
      cc: ['muhammadi@ssl.com'],
      bcc: ['muhammadi+2@ssl.com'],
      subject: 'Welcome to DevvalZ'
    )
  end
end
