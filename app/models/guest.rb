class Guest < ApplicationRecord
  RSVP_STATUSES = %w[invited yes no maybe]

  RSVP_EMOJI = {
    "invited" => "✉️",
    "yes" => "✅",
    "no" => "❌",
    "maybe" => "🤔"
  }.freeze

  belongs_to :party
  has_many :items, dependent: :nullify

  validates :name, presence: true
  validates :rsvp_status, inclusion: { in: RSVP_STATUSES }, allow_nil: true

  before_validation :default_rsvp_status, on: :create

  def emoji
    RSVP_EMOJI.fetch(rsvp_status, "✉️")
  end

  private

  def default_rsvp_status
    self.rsvp_status ||= "invited"
  end
end
