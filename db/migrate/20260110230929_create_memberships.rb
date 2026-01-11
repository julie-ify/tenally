class CreateMemberships < ActiveRecord::Migration[7.1]
  def change
    create_table :memberships do |t|
      t.references :user,    null: false, foreign_key: true
      t.references :account, null: false, foreign_key: true
      t.references :role,    null: false, foreign_key: true

      t.boolean :active, null: false, default: true

      t.timestamps
    end

    # A user can only have ONE role per account
    add_index :memberships,
              [:user_id, :account_id],
              unique: true,
              name: "index_memberships_on_user_and_account"
  end
end
