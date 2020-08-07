class User < ApplicationRecord
  devise :database_authenticatable, :registerable, :confirmable
  include DeviseTokenAuth::Concerns::User
  rolify
end
