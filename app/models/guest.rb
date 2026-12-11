class Guest < ApplicationRecord
  RSVP_STATUSES = %w[invited yes no maybe]

  belongs_to :party
  has_many :items, dependent: :nullify

  validates :name, presence: true
  validates :rsvp_status, inclusion: { in: RSVP_STATUSES }, allow_nil: true

  before_validation :default_rsvp_status, on: :create

  private

  def default_rsvp_status
    self.rsvp_status ||= "invited"
  end
end
