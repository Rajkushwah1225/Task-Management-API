class ApplicationController < ActionController::API

    before_action :authorize_request
    attr_reader :current_user

    private
    def authorise_request
        header = request.headers['Authorization']
        token = header.split('').last if header
        decoded = JwtService.decode(token)
        @current_user = User.find(decoded['user_id']) if decoded
    rescue 
        render json: {error: "Unauthorized"} , status: :Unauthorized
    end
end
