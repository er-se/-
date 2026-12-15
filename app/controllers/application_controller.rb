class ApplicationController < ActionController::Base
  helper_method :current_user, :logged_in?, :can_create_posts?

  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end

  def logged_in?
    !current_user.nil?
  end

  def can_create_posts?
    logged_in? && ["teacher", "lab_assistant"].include?(current_user.status)
  end
end
