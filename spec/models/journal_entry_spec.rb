require "rails_helper"

RSpec.describe JournalEntry, type: :model do
  let(:client) { Client.create!(name: "Carol", email: "carol@example.com") }

  it "is valid with a client and body" do
    expect(JournalEntry.new(client: client, body: "Felt good today")).to be_valid
  end

  it "requires a client" do
    expect(JournalEntry.new(body: "orphan entry")).not_to be_valid
  end

  it "requires a body" do
    expect(JournalEntry.new(client: client, body: "")).not_to be_valid
  end
end
