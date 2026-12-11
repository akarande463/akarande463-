class Party < ApplicationRecord
  PARTY_TYPES = %w[potluck pregame birthday other]

  PARTY_TYPE_EMOJI = {
    "potluck" => "🍲",
    "pregame" => "🍻",
    "birthday" => "🎂",
    "other" => "🎉"
  }.freeze

  belongs_to :user
  has_many :guests, dependent: :destroy
  has_many :items, dependent: :destroy

  validates :name, presence: true
  validates :party_type, presence: true, inclusion: { in: PARTY_TYPES }
  validates :invite_token, presence: true, uniqueness: true

  before_validation :generate_invite_token, on: :create

  def emoji
    PARTY_TYPE_EMOJI.fetch(party_type, "🎉")
  end

  def claimed_items_count
    items.select(&:claimed?).size
  end

  private

  def generate_invite_token
    self.invite_token ||= SecureRandom.urlsafe_base64(12)
  end
end
