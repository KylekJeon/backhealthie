JournalEntry.destroy_all
CareRelationship.destroy_all
Client.destroy_all
Provider.destroy_all

# --- Providers ---
alice = Provider.create!(name: "Alice Dietitian", email: "alice@example.com")
bob   = Provider.create!(name: "Bob Nutritionist", email: "bob@example.com")

# --- Clients ---
carol = Client.create!(name: "Carol", email: "carol@example.com")
dave  = Client.create!(name: "Dave",  email: "dave@example.com")
erin  = Client.create!(name: "Erin",  email: "erin@example.com")

# --- Care relationships ---
CareRelationship.create!(provider: alice, client: carol, plan: "premium")
CareRelationship.create!(provider: bob,   client: carol, plan: "basic")

# Dave and Erin each see one provider.
CareRelationship.create!(provider: alice, client: dave, plan: "basic")
CareRelationship.create!(provider: bob,   client: erin, plan: "premium")

# --- Journal entries (spread across dates to make sorting visible) ---
carol.journal_entries.create!(body: "Carol day 1", created_at: 5.days.ago)
carol.journal_entries.create!(body: "Carol day 2", created_at: 2.days.ago)
dave.journal_entries.create!(body: "Dave day 1",   created_at: 4.days.ago)
dave.journal_entries.create!(body: "Dave day 2",   created_at: 1.day.ago)
erin.journal_entries.create!(body: "Erin day 1",   created_at: 3.days.ago)

puts "Seeded #{Provider.count} providers, #{Client.count} clients, " \
     "#{CareRelationship.count} care relationships, #{JournalEntry.count} journal entries."

# Quick sanity check of the four queries (optional — prints to console on seed):
puts "\n--- Query checks ---"
puts "Query 1 (Alice's clients): #{alice.clients.pluck(:name).join(', ')}"
puts "Query 2 (Carol's providers): #{carol.providers.pluck(:name).join(', ')}"
puts "Query 3 (Carol's entries, newest first): #{carol.journal_entries_newest_first.pluck(:body).join(', ')}"
puts "Query 4 (Alice's clients' entries, newest first): #{alice.client_journal_entries_newest_first.pluck(:body).join(', ')}"
