class SessionsController < ApplicationController
  def new
    # Renders the login form
  end

  def create
    # user = User.find_by(name: params[:name])

    # if user
    #   session[:user_id] = user.id
    #   redirect_to articles_path, notice: "Logged in as #{user.name}"
    # else
    #  flash.now[:alert] = "User not found"
    #   render :new, status: :unprocessable_entity
    # end
    user = User.find_by(email: params[:email])
    if user&.authenticate(params[:password])
      session[:user_id] = user.id
      render json: { message: "Logged in" }
    else
      render json: { error: "Invalid credentials" }, status: :unauthorized
    end
  end

  def destroy
    session.delete(:user_id)
    redirect_to articles_path, notice: "Logged out"
  end
end
