desc "Fill the database tables with some sample data"
task({ sample_data: :environment }) do
  host = User.find_or_create_by!(email: "host@example.com") do |u|
    u.password = "password"
  end

  party = Party.find_or_create_by!(name: "Friendsgiving", user: host) do |p|
    p.party_type = "potluck"
    p.date = 1.week.from_now
    p.location = "Anisha's apartment"
  end

  [
    ["Maya", "yes"],
    ["Jordan", "maybe"],
    ["Priya", "invited"],
  ].each do |name, rsvp_status|
    Guest.find_or_create_by!(name: name, party: party) do |g|
      g.rsvp_status = rsvp_status
    end
  end

  [
    ["Turkey", "food"],
    ["Mashed potatoes", "food"],
    ["Sparkling cider", "drink"],
    ["Paper plates", "supplies"],
  ].each do |name, category|
    Item.find_or_create_by!(name: name, party: party) do |i|
      i.category = category
    end
  end

  puts "Sample data created. Sign in as host@example.com / password"
end
