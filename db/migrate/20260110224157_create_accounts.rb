class CreateAccounts < ActiveRecord::Migration[7.1]
  def change
    create_table :accounts do |t|
      t.string  :name, null: false

      t.string  :stripe_customer_id
      t.string  :billing_email
      t.string  :country
      t.string  :currency, null: false, default: "usd"

      t.integer :status, null: false, default: 1

      t.timestamps
    end

    add_index :accounts, :stripe_customer_id, unique: true
    add_index :accounts, :name, unique: true
    add_index :accounts, :status
  end
end
