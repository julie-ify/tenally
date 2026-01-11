class Membership < ApplicationRecord
  belongs_to :user
  belongs_to :account
  belongs_to :role

  validates :user_id, uniqueness: { scope: :account_id }
  validates :active, inclusion: { in: [true, false] }

  scope :active, -> { where(active: true) }
end
