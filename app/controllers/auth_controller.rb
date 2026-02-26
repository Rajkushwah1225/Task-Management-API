class AuthController < ApplicationController

    def signup
      user = User.new(user_params)
      if user.save
        token = JwtService.encode(user_id: users.id)
        render json: {token: token}
      else
        render json: {errors: user.errors.full_messages}, status: :unprocessable_entity
    end

    def login
        user = User.find_by(email: params[:email])
        if user&.authenticate(params[:password])
            token = JwtService.encode(user_id: user.id)
            render json: {token: token}
        else
            render json: {error: "Invalid Credentials"}
        end
    end



    private 

    def user_params
        params.permit(:name, :email, :password, :role)
    end
end