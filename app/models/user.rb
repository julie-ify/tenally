class User < ApplicationRecord
  has_many :memberships, dependent: :destroy
  has_many :accounts, through: :memberships

  validates :email,
            presence: true,
            uniqueness: { case_sensitive: false },
            format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :first_name, :last_name, presence: true
  validates :active, inclusion: { in: [true, false] }

  before_save :normalize_email

  private

  def normalize_email
    self.email = email.downcase
  end
end
