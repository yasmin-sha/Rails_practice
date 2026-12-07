class CreateProfiles < ActiveRecord::Migration[7.1]
  def change
    create_table :profiles do |t|
      t.text :bio
      t.string :phone
      t.references :customer, null: false, foreign_key: true

      t.timestamps
    end
  end
end
