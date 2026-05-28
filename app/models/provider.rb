class Provider < ApplicationRecord
  has_many :care_relationships, dependent: :destroy
  has_many :clients, through: :care_relationships # Query 1: all clients for a given provider
  has_many :journal_entries, through: :clients

  validates :name, presence: true
  validates :email, presence: true, uniqueness: { case_sensitive: false }, format: { with: URI::MailTo::EMAIL_REGEXP }

  # Query 4: all journal entries across all clients of a given provider, sorted by date
  def client_journal_entries_newest_first
    journal_entries.order(created_at: :desc)
  end
end
