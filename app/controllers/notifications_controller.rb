class NotificationsController < ApplicationController
  before_action :require_login

  def index
    @notifications = current_user.notifications.order(created_at: :desc)
  end

  def mark_as_read
    notification = current_user.notifications.find(params[:id])
    notification.update(read: true)
    redirect_to notification.link.presence || posts_path
  end

  private

  def require_login
    unless logged_in?
      redirect_to login_path, alert: "Сначала войдите в систему"
    end
  end
end
