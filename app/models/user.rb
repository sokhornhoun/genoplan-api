class User < ApplicationRecord
  devise :database_authenticatable, :validatable, :recoverable, :registerable, :confirmable
  include DeviseTokenAuth::Concerns::User
  rolify
end
