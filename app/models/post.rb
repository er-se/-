class Post < ApplicationRecord
  belongs_to :user
  has_one_attached :image
  has_many :comments, dependent: :destroy
  validates :title, presence: true, length: { minimum: 3 }
  validates :body, presence: true, length: { minimum: 10 }
  validates :category, presence: true
  validates :status, inclusion: { in: ["active", "closed"] }
  after_initialize :set_default_status, if: :new_record?

  private

  def set_default_status
    self.status ||= "active"
  end
end
