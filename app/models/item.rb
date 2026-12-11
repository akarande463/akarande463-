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

  after_commit :broadcast_checklist_refresh

  def claimed?
    guest_id.present?
  end

  def emoji
    CATEGORY_EMOJI.fetch(category, "✨")
  end

  private

  def broadcast_checklist_refresh
    broadcast_replace_to(
      party,
      target: "checklist_section",
      partial: "party_templates/checklist_section",
      locals: { the_party: party }
    )
  end
end
