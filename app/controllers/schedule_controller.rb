class ScheduleController < ApplicationController
  before_action :require_login

  def index
  end

  private

  def require_login
    unless logged_in?
      redirect_to login_path, alert: "Сначала войдите в систему"
    end
  end
end
