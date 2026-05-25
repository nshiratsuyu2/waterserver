class ApplicationController < ActionController::Base
  # Run this check for any Devise-related controller actions
  before_action :configure_permitted_parameters, if: :devise_controller?

  protected

  def configure_permitted_parameters
    # 1. Standard Devise permit rules
    devise_parameter_sanitizer.permit(:sign_up, keys: [:name, :image])
    devise_parameter_sanitizer.permit(:account_update, keys: [:name, :profile, :image])

  end
end
