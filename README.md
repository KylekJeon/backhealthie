# BackHealthie

A small Rails app modeling **providers** (e.g. dietitians), their **clients**, and
client **journal entries**.

## Setup

```bash
bundle install
bin/rails db:create
bin/rails db:migrate
bin/rails db:seed
bin/rails db:test:prepare
```

## Queries

The four required queries and where each lives.

### 1. All clients for a given provider

Satisfied by the `has_many through:` association on `Provider`:

```ruby
provider.clients

# equivalent to:
# Client.joins(:care_relationships).where(care_relationships: { provider_id: provider.id })
```

### 2. All providers for a given client

Satisfied by the `has_many through:` association on `Client`:

```ruby
client.providers

# equivalent to:
# Provider.joins(:care_relationships).where(care_relationships: { client_id: client.id })
```

### 3. All journal entries for a given client, sorted by date

Instance method on `Client` (newest first):

```ruby
client.journal_entries_newest_first

# equivalent to:
# JournalEntry.where(client_id: client.id).order(created_at: :desc)
```

### 4. All journal entries across all clients of a given provider, sorted by date

Instance method on `Provider`, backed by a `has_many :journal_entries, through: :clients`
association so it runs as a single query (no N+1):

```ruby
provider.client_journal_entries_newest_first

# equivalent to:
#   JournalEntry.joins(client: :care_relationships)
#               .where(care_relationships: { provider_id: provider.id })
#               .order(created_at: :desc)
```

## Files I worked on

The files I authored or edited directly:

**Models**

- `app/models/provider.rb`
- `app/models/client.rb`
- `app/models/care_relationship.rb`
- `app/models/journal_entry.rb`

**Migrations**

- `db/migrate/*_create_providers.rb`
- `db/migrate/*_create_clients.rb`
- `db/migrate/*_create_care_relationships.rb`
- `db/migrate/*_create_journal_entries.rb`

**Seeds**

- `db/seeds.rb`

**Specs**

- `spec/models/provider_spec.rb`
- `spec/models/client_spec.rb`
- `spec/models/care_relationship_spec.rb`
- `spec/models/journal_entry_spec.rb`

**Docs**

- `README.md`