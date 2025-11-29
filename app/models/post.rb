class Post < ApplicationRecord
  validates :title, presence: true, length: { maximum: 20 }
  validates :start_date, presence: true
  validates :end_date, presence: true
  validates :memo, length: { maximum: 500}

  validate :custom_validate

  private

  def custom_validate
    if end_date < start_date
      errors.add(:end_date)
    end
  end
end