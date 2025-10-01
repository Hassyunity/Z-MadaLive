class ApplicationController < ActionController::API
  def authenticate_user!
    header = request.headers['Authorization']
    token = header.split(' ').last if header
    begin
      decoded = JWT.decode(token, Rails.application.secret_key_base)[0]
      @current_user = User.find(decoded["user_id"])
    rescue
      render json: { error: "Not Authorized" }, status: :unauthorized
    end
  end

  def current_user
    @current_user
  end
end
