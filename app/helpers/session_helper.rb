module SessionHelper
  def current_user_custom
    @current_user ||= User.find(session[:user_id]) if session[:user_id]
  end
end
