json.extract! user, :id, :first_name, :last_name, :birth_date, :email_address, :created_at, :updated_at
json.url user_url(user, format: :json)
