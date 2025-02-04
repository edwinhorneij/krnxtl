class Link < ApplicationRecord
  belongs_to :user, inverse_of: :links
  belongs_to :friend, inverse_of: :links, class_name: "User"
end
