class Reservation < ApplicationRecord
  belongs_to :user
  belongs_to :room

  validates :check_in, presence: true
  validates :check_out, presence: true
  validates :guest_count, presence: true,
            numericality: { greater_than_or_equal_to: 1 }

  validate :check_in_not_in_past
  validate :check_out_after_check_in

  # 宿泊日数
  def nights
    return 0 unless check_in && check_out
    (check_out - check_in).to_i
  end

  # 支払い金額 = 料金 × 宿泊日数 × 人数
  def calculate_total_price
    return 0 unless room && guest_count
    room.price * nights * guest_count
  end

  private

  # チェックイン日は本日以降
  def check_in_not_in_past
    return if check_in.blank?
    if check_in < Date.current
      errors.add(:check_in, "は本日以降の日付にしてください")
    end
  end

  # チェックアウト日はチェックイン日より後
  def check_out_after_check_in
    return if check_in.blank? || check_out.blank?
    if check_out <= check_in
      errors.add(:check_out, "はチェックイン日より後の日付にしてください")
    end
  end
end