class Role < ApplicationRecord
  has_many :memberships, dependent: :restrict_with_exception

  enum :name, {
    owner: 0,
    admin: 1,
    member: 2,
    auditor: 3
  }

  validates :name, inclustion: { in: names.keys }
end
