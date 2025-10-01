module Api
  module V1
    class SessionsController < ApplicationController
      # POST /api/v1/login
      def create
        user = User.find_by(email: params[:email])
        if user && user.valid_password?(params[:password])
          token = encode_jwt({ user_id: user.id })
          render json: { token: token }, status: :ok
        else
          render json: { error: "Invalid email or password" }, status: :unauthorized
        end
      end

      private

      def encode_jwt(payload)
        JWT.encode(payload, Rails.application.secret_key_base)
      end
    end
  end
end
