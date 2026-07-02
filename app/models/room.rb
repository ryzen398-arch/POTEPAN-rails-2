class Room < ApplicationRecord
  belongs_to :user
  has_many :reservations, dependent: :destroy
  has_one_attached :image

  # 必須項目
  validates :name, presence: true
  validates :details, presence: true
  validates :price, presence: true
  validates :address, presence: true
  # 料金は1円以上
  validates :price, numericality: { greater_than_or_equal_to: 1 }

  scope :by_area, ->(area) {
    where("address LIKE ?", "%#{area}%") if area.present?
  }

  scope :search_keyword, ->(keyword) {
    if keyword.present?
      where("name LIKE :kw OR details LIKE :kw", kw: "%#{keyword}%")
    end
  }

  def display_image
    image.attached? ? image : "no_image.png"
  end
end