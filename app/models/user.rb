class User < ApplicationRecord
  include Discard::Model

  has_secure_password
  has_many :sessions, dependent: :destroy

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  has_many :links, dependent: :destroy, inverse_of: :user
  has_many :friends, through: :links, inverse_of: :users
  has_many :users, through: :links, inverse_of: :friends

  has_many :posts, dependent: :destroy, inverse_of: :user
  has_many :comments, dependent: :destroy, inverse_of: :user

  def full_name
    "#{first_name} #{last_name}"
  end
end
