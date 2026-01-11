class Account < ApplicationRecord
  has_many :memberships, dependent: :destroy
  has_many :users, through: :memberships

  enum :status, {
    active: 0,
    suspended: 1,
    canceled: 2
  }

  validates :name, presence: true, uniqueness: true
  validates :status, :currency, presence: true
  validates :stripe_customer_id, uniqueness: true, allow_nil: true
  validates :billing_email, format: { with: URI::MailTo::EMAIL_REGEXP }, allow_nil: true
  validates :status, inclusion: { in: statuses.keys }
end
