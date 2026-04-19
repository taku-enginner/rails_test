class UsersController < ApplicationController
  def index
    render json: User.all
  end

  def create
    if User.create(user_params)
      render json: {res: "create_ok"}
    else
      render json: {res: "create_ng"}
    end
  end

  def destroy
    if User.find(params[:id]).destroy
      render json: {res: "destroy_ok"}
    else
      render json: {res: "destroy_ng"}
    end
  end

  private

  def user_params
    params.require(:user).permit(:name, :email)
  end
end
