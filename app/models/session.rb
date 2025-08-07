class Session < ApplicationRecord
  belongs_to :user

  def self.sweep(time = 1.day)
    where(updated_at: ...time.ago).or(where(created_at: ...7.days.ago)).delete_all
  end
end
