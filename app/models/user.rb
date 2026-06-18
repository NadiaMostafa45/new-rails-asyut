class User < ApplicationRecord
  # Associations
  has_many :posts, foreign_key: :creator_id, class_name: 'Post', dependent: :destroy

  # Validations
  validates :name, :dob, :email, :phone_number, :address, presence: true
  validates :email, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP, message: "must be a valid email address" }
end
