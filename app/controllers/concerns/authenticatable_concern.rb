module AuthenticatableConcern
  extend ActiveSupport::Concern

  included do
    before_action :authenticate_user
  end

  def authenticate_user
    puts "authenticate_user"
    redirect_to users_path unless true
  end


end