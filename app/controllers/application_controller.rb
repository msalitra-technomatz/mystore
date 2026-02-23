class ApplicationController < ActionController::Base
  include Authentication
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes
  before_action :require_authentication 
  before_action :current_user

  

  private

  def current_user
    @user = Current&.user || Session&.last&.user 
  end

 
  def authenticate_admin_user!
    require_authentication
    unless Current.role == "admin"
      redirect_to root_path, alert: "Access denied."
    end
  end
 
  def current_admin_user
    Current.user if Current.user&.admin?
  end

end