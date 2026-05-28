require "rails_helper"

RSpec.describe Client, type: :model do
  let(:alice) { Provider.create!(name: "Alice", email: "alice@example.com") }
  let(:bob)   { Provider.create!(name: "Bob",   email: "bob@example.com") }
  let(:carol) { Client.create!(name: "Carol", email: "carol@example.com") }

  describe "validations" do
    it "requires a name" do
      client = Client.new(name: nil, email: "x@example.com")
      client.valid?
      expect(client.errors[:name]).to be_present
    end

    it "requires a unique email" do
      carol
      dup = Client.new(name: "Other", email: "carol@example.com")
      expect(dup).not_to be_valid
    end

    it "rejects a malformed email" do
      expect(Client.new(name: "X", email: "not-an-email")).not_to be_valid
    end
  end

  describe "associations and queries" do
    before do
      CareRelationship.create!(provider: alice, client: carol, plan: "premium")
      CareRelationship.create!(provider: bob,   client: carol, plan: "basic")

      carol.journal_entries.create!(body: "Carol older", created_at: 5.days.ago)
      carol.journal_entries.create!(body: "Carol newer", created_at: 1.day.ago)
    end

    it "returns all providers for a given client" do
      expect(carol.providers).to contain_exactly(alice, bob)
    end

    it "returns its journal entries sorted newest first" do
      expect(carol.journal_entries_newest_first.pluck(:body))
        .to eq(["Carol newer", "Carol older"])
    end
  end
end
