class UsersController < ApplicationController
def index
  @users = User.all
end

def new
  
end

def create

end

def edit
  @user = User
end

def update

end

def show
  @user = User.find(params[:id])
end

def destroy

end

end
