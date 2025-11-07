class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  # Rails blocked the request because of CSRF token so we used (protect_from_forgery with: :null_session)
  allow_browser versions: :modern
  protect_from_forgery with: :null_session
end
