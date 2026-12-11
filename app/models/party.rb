class Party < ApplicationRecord
  PARTY_TYPES = %w[potluck pregame birthday other]

  PARTY_TYPE_EMOJI = {
    "potluck" => "🍲",
    "pregame" => "🍻",
    "birthday" => "🎂",
    "other" => "🎉"
  }.freeze

  VIBE_PRESETS = {
    "potluck" => ["Friendsgiving", "Holiday Potluck", "Girlsmas", "Summer BBQ"],
    "pregame" => ["Game Day", "Pregame Rager", "Casual Pregame"],
    "birthday" => ["Milestone Birthday", "Kids Birthday", "Surprise Party"],
    "other" => ["Game Night", "Movie Night", "Housewarming"]
  }.freeze

  VIBE_SUGGESTIONS = {
    "potluck" => {
      decor: ["String lights", "Buffet table labels", "Disposable tablecloth", "Serving platters"],
      food: ["Mac and cheese", "Green bean casserole", "Mashed potatoes", "Dinner rolls", "Salad"],
      drink: ["Sparkling cider", "Hot cocoa", "Mulled wine", "Lemonade"],
      supplies: ["Paper plates", "Napkins", "Disposable cutlery", "To-go containers"]
    },
    "pregame" => {
      decor: ["String lights", "Bluetooth speaker", "Coasters", "Neon sign"],
      food: ["Chips and dip", "Charcuterie board", "Pizza rolls", "Wings"],
      drink: ["Mixers", "Ice", "Red cups", "Seltzer"],
      supplies: ["Cups", "Napkins", "Bottle opener", "Trash bags"]
    },
    "birthday" => {
      decor: ["Balloons", "Happy birthday banner", "Confetti", "Photo backdrop"],
      food: ["Birthday cake", "Cupcakes", "Pizza", "Snack platter"],
      drink: ["Soda", "Juice boxes", "Sparkling cider"],
      supplies: ["Candles", "Party favors", "Paper plates"]
    },
    "other" => {
      decor: ["String lights", "Tablecloth", "Candles"],
      food: ["Snack platter", "Finger foods"],
      drink: ["Soda", "Water", "Juice"],
      supplies: ["Paper plates", "Napkins", "Cups"]
    }
  }.freeze

  ACTIVITY_IDEAS = {
    "potluck" => ["Potluck bingo (guess who brought what)", "Recipe swap cards", "Guess-the-dish game"],
    "pregame" => ["Flip cup", "Kings cup", "Never have I ever", "Playlist takeover countdown"],
    "birthday" => ["Photo booth / props", "Trivia about the birthday person", "Karaoke"],
    "other" => ["Icebreaker bingo", "Charades", "Playlist takeover"]
  }.freeze

  belongs_to :user
  has_many :guests, dependent: :destroy
  has_many :items, dependent: :destroy

  validates :name, presence: true
  validates :party_type, presence: true, inclusion: { in: PARTY_TYPES }
  validates :invite_token, presence: true, uniqueness: true

  before_validation :generate_invite_token, on: :create

  def self.shopping_search_url(query)
    "https://www.amazon.com/s?k=#{ERB::Util.url_encode(query)}"
  end

  def self.inspo_search_url(query)
    "https://www.pinterest.com/search/pins/?q=#{ERB::Util.url_encode(query)}"
  end

  def self.playlist_search_url(query)
    "https://open.spotify.com/search/#{ERB::Util.url_encode(query)}"
  end

  def emoji
    PARTY_TYPE_EMOJI.fetch(party_type, "🎉")
  end

  def claimed_items_count
    items.select(&:claimed?).size
  end

  def vibe_presets
    VIBE_PRESETS.fetch(party_type, [])
  end

  def decor_suggestions
    VIBE_SUGGESTIONS.dig(party_type, :decor) || []
  end

  def food_suggestions
    VIBE_SUGGESTIONS.dig(party_type, :food) || []
  end

  def drink_suggestions
    VIBE_SUGGESTIONS.dig(party_type, :drink) || []
  end

  def supply_suggestions
    VIBE_SUGGESTIONS.dig(party_type, :supplies) || []
  end

  def activity_ideas
    ACTIVITY_IDEAS.fetch(party_type, [])
  end

  def search_phrase
    [vibe.presence, party_type.humanize, "party"].compact.join(" ")
  end

  private

  def generate_invite_token
    self.invite_token ||= SecureRandom.urlsafe_base64(12)
  end
end
