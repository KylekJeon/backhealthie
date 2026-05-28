class CreateCareRelationships < ActiveRecord::Migration[8.1]
  def change
    create_table :care_relationships do |t|
      t.references :provider, null: false, foreign_key: true
      t.references :client, null: false, foreign_key: true
      t.string :plan, null: false, default: "basic"

      t.timestamps
    end

    add_index :care_relationships, [ :provider_id, :client_id ], unique: true
  end
end
