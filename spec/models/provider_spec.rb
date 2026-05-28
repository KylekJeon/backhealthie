require "rails_helper"

RSpec.describe Provider, type: :model do
  let(:alice) { Provider.create!(name: "Alice", email: "alice@example.com") }
  let(:bob)   { Provider.create!(name: "Bob",   email: "bob@example.com") }
  let(:carol) { Client.create!(name: "Carol", email: "carol@example.com") }
  let(:dave)  { Client.create!(name: "Dave",  email: "dave@example.com") }
  let(:erin)  { Client.create!(name: "Erin",  email: "erin@example.com") }

  describe "validations" do
    it "requires a name" do
      provider = Provider.new(name: nil, email: "x@example.com")
      provider.valid?
      expect(provider.errors[:name]).to be_present
    end

    it "requires a unique email" do
      alice
      dup = Provider.new(name: "Other", email: "alice@example.com")
      expect(dup).not_to be_valid
    end

    it "rejects a malformed email" do
      expect(Provider.new(name: "X", email: "not-an-email")).not_to be_valid
    end
  end

  describe "associations and queries" do
    before do
      CareRelationship.create!(provider: alice, client: carol, plan: "premium")
      CareRelationship.create!(provider: bob,   client: carol, plan: "basic")
      CareRelationship.create!(provider: alice, client: dave,  plan: "basic")
      CareRelationship.create!(provider: bob,   client: erin,  plan: "premium")

      carol.journal_entries.create!(body: "Carol older", created_at: 5.days.ago)
      carol.journal_entries.create!(body: "Carol newer", created_at: 1.day.ago)
      dave.journal_entries.create!(body: "Dave entry",   created_at: 3.days.ago)
      erin.journal_entries.create!(body: "Erin entry",   created_at: 2.days.ago)
    end

    it "returns all clients for a given provider" do
      expect(alice.clients).to contain_exactly(carol, dave)
    end

    it "returns all journal entries across its clients, newest first" do
      bodies = alice.client_journal_entries_newest_first.pluck(:body)
      expect(bodies).to eq(["Carol newer", "Dave entry", "Carol older"])
      expect(bodies).not_to include("Erin entry")
    end

    it "includes a shared client's entries" do
      expect(bob.client_journal_entries_newest_first.pluck(:body))
        .to include("Carol newer", "Carol older", "Erin entry")
    end
  end
end
