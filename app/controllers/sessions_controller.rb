class SessionsController < ApplicationController


  def new
  end

  def create
   email = params[:email]
   password = params[:password]
   user = User.find_by(email: email)

   if user && user.authenticate(password)
    reset_session
    session[:user_id] = user.id
    redirect_to products_path, notice: "Logged in successfully"
   else
    flash.now[:alert] = "Invalid email or password"
    render :new, status: :unprocessable_entity
   end
  end

  def destroy
    session[:user_id] = nil
    reset_session
    redirect_to new_session_path, notice: "Logged out successfully", status: :see_other
  end

  
end
