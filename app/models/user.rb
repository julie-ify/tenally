class User < ApplicationRecord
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
