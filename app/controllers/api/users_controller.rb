class Api::UsersController < ApplicationController
  skip_before_action :verify_authenticity_token
  # list users
  def index
    render json: User.all
  end

  # create a user
  def create
    user_data = user_params.to_h
    user_data[:role] ||= "viewer"
    user = User.new(user_data)

    if user.save
      render json: user, status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # show a user
  def show
    render json: User.find(params[:id])
  end

  # update a user
  def update
    user = User.find(params[:id])
    if user.update(user_params)
      render json: user, status: :ok
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # delete a user
  def destroy
    user =  User.find(params[:id])
    user.destroy
    head :no_content
  end

  private

  def user_params
    params.require(:user).permit(:name, :email, :role)
  end
end
