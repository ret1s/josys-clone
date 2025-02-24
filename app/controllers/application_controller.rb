class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  before_action :configure_permitted_parameters, if: :devise_controller?

  def not_authorized
    render "shared/not_authorized"
  end

  protected

  def after_sign_in_path_for(resource)
    apps_path
  end

  def after_sign_out_path_for(resource)
    root_path
  end

  def authenticate_admin!
    unless current_user.is_admin?
      redirect_to not_authorized_path
    end
  end

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:organization_id])
  end
end
