class Client < ApplicationRecord
  has_many :care_relationships, dependent: :destroy
  has_many :providers, through: :care_relationships # Query 2: all providers for a given client
  has_many :journal_entries, dependent: :destroy

  validates :name, presence: true
  validates :email, presence: true, uniqueness: { case_sensitive: false }, format: { with: URI::MailTo::EMAIL_REGEXP }

  # Query 3: all journal entries for a given client, sorted by date
  def journal_entries_newest_first
    journal_entries.order(created_at: :desc)
  end
end
