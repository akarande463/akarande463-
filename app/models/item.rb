class Item < ApplicationRecord
  CATEGORIES = %w[food drink supplies decor other]

  CATEGORY_EMOJI = {
    "food" => "🍔",
    "drink" => "🥤",
    "supplies" => "🧻",
    "decor" => "🎀",
    "other" => "✨"
  }.freeze

  belongs_to :party
  belongs_to :guest, optional: true

  validates :name, presence: true
  validates :category, presence: true, inclusion: { in: CATEGORIES }

  def claimed?
    guest_id.present?
  end

  def emoji
    CATEGORY_EMOJI.fetch(category, "✨")
  end
end
