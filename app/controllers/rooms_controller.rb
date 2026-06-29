class RoomsController < ApplicationController
    before_action :authenticate_user!, except: [:index, :show, :search]
    before_action :set_room, only: [:show, :edit, :update, :destroy]
    before_action :check_owner, only: [:edit, :update, :destroy]
    
    # トップページ
    def index
    end
    
    # 検索結果ページ
    def search
        @rooms = Room.by_area(params[:area]).search_keyword(params[:keyword])
        @count = @rooms.count
    end
    
    def show
        @reservation = Reservation.new
    end
    
    def new
        @room = current_user.rooms.build
    end
    
    def create
        @room = current_user.rooms.build(room_params)
        if @room.save
            redirect_to @room, notice: "施設を登録しました"
        else
            render :new, status: :unprocessable_entity
        end
    end
    
    def edit
    end
    
    def update
        if @room.update(room_params)
            redirect_to @room, notice: "施設情報を更新しました"
        else
            render :edit, status: :unprocessable_entity
        end
    end
    
    def destroy
        @room.destroy
        redirect_to own_rooms_path, notice: "施設を削除しました"
    end
    
    # 自分が登録した施設一覧
    def own
        @rooms = current_user.rooms.order(created_at: :desc)
    end
    
    private
    
    def set_room
        @room = Room.find(params[:id])
    end
    
    def check_owner
        redirect_to rooms_path, alert: "権限がありません" unless @room.user == current_user
    end
    
    def room_params
        params.require(:room).permit(:facility, :name, :details, :price, :address, :image)
    end
end