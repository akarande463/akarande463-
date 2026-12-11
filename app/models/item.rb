class Item < ApplicationRecord
  CATEGORIES = %w[food drink supplies other]

  belongs_to :party
  belongs_to :guest, optional: true

  validates :name, presence: true
  validates :category, presence: true, inclusion: { in: CATEGORIES }

  def claimed?
    guest_id.present?
  end
end
