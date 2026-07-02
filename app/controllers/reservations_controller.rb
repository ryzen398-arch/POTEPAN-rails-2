class ReservationsController < ApplicationController
  before_action :authenticate_user!
  
  # 予約した施設一覧
  def index
    @reservations = current_user.reservations.includes(:room).order(created_at: :desc)
  end
  
  # 予約確認ページ
  def confirm
    @room = Room.find(params[:room_id])
    @reservation = current_user.reservations.build(reservation_params)
    @reservation.room = @room
    
    if @reservation.invalid?
      redirect_to @room, alert: @reservation.errors.full_messages.join(", ")
      return
    end
    # 問題なければ confirm.html.erb が表示される
  end
  
  # 予約確定
  def create
    @room = Room.find(params[:room_id])
    @reservation = current_user.reservations.build(reservation_params)
    @reservation.room = @room
    @reservation.total_price = @reservation.calculate_total_price
    
    if @reservation.save
      redirect_to reservations_path, notice: "予約を確定しました"
    else
      redirect_to @room, alert: @reservation.errors.full_messages.join(", ")
    end
  end
  
  def destroy
    @reservation = current_user.reservations.find(params[:id])
    @reservation.destroy
    redirect_to reservations_path, notice: "予約をキャンセルしました"
  end
  
  private
  
  def reservation_params
    params.require(:reservation).permit(:check_in, :check_out, :guest_count)
  end
end