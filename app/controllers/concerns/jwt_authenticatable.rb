module JwtAuthenticatable
  extend ActiveSupport::Concern

  included do
    before_action :authenticate_request
  end

  private

  def authenticate_request
    header = request.headers["Authorization"]
    if header.nil?
      render json: { errors: [ "No token provided" ] }, status: :unauthorized
      return
    end
    header = header.split(" ").last
    begin
      decoded = JWT.decode(header, Rails.application.credentials.secret_key_base)[0]
      @current_user = User.find(decoded["user_id"])
    rescue ActiveRecord::RecordNotFound, JWT::DecodeError
      render json: { errors: [ "Invalid token" ] }, status: :unauthorized
    end
  end
end
