class User < ApplicationRecord
  enum role: {
    viewer: 0,
    admin: 1
  }
  validates :email, presence: true, uniqueness: { case_sensitive: true }
end
