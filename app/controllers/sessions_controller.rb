class SessionsController < ApplicationController
  def new
  end
  
  def create
    user = User.find_by(username: params[:username])
    if user && user.authenticate(params[:password])
      session[:user_id] = user.id
      if user.username == 'admin'
        redirect_to admin_dashboard_path, notice: 'Admin logged in successfully!'
      else
        redirect_to root_path, notice: 'Logged in successfully!'
      end
    else
      flash.now[:alert] = 'Invalid username or password'
      render :new
    end
  end
  
  def destroy
    session[:user_id] = nil
    redirect_to root_path, notice: 'Logged out successfully!'
  end
end