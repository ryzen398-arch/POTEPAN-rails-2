class Users::ProfilesController < ApplicationController
  before_action :authenticate_user!
  
  def show
    @user = current_user
  end
  
  def edit
    @user = current_user
  end
  
  def update
    @user = current_user
    if @user.update(profile_params)
      redirect_to "/users/profile", notice: "プロフィールを更新しました"
    else
      render :edit, status: :unprocessable_entity
    end
  end
  
  private
  
  def profile_params
    params.require(:user).permit(:username, :profile)
  end
  
  def profile_params
    params.require(:user).permit(:username, :profile, :avatar)
  end
  
end
