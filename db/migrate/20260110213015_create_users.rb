class CreateUsers < ActiveRecord::Migration[7.1]
  def change
    create_table :users do |t|
      t.string :first_name, null: false
      t.string :last_name, null: false
      t.string :email, null: false
      t.string :password_digest
      t.boolean :active, null: false, default: true

      t.timestamps
    end

    # Indexes for uniqueness and normalization
    add_index :users, "LOWER(email)", unique: true, name: "index_users_on_lower_email"
  end
end
