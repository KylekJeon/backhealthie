require "rails_helper"

RSpec.describe CareRelationship, type: :model do
  let(:provider) { Provider.create!(name: "Alice", email: "alice@example.com") }
  let(:client)   { Client.create!(name: "Carol", email: "carol@example.com") }

  it "is valid with a provider, client, and plan" do
    rel = CareRelationship.new(provider: provider, client: client, plan: "premium")
    expect(rel).to be_valid
  end

  it "defaults to the basic plan" do
    rel = CareRelationship.create!(provider: provider, client: client)
    expect(rel.plan).to eq("basic")
  end

  it "exposes enum helpers" do
    rel = CareRelationship.create!(provider: provider, client: client, plan: "premium")
    expect(rel.premium?).to be(true)
    expect(rel.basic?).to be(false)
  end

  it "rejects a duplicate provider/client pair (unique index)" do
    CareRelationship.create!(provider: provider, client: client, plan: "basic")
    dup = CareRelationship.new(provider: provider, client: client, plan: "premium")
    expect { dup.save!(validate: false) }.to raise_error(ActiveRecord::RecordNotUnique)
  end
end
