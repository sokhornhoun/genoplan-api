class Api::V1::UsersController < ApplicationController
  # GET /user
  def show
    render json: {data: current_api_v1_user}
  end
end
