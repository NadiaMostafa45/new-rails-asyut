class Editor < ApplicationRecord
  # Associations
  has_many :post_editors, dependent: :destroy
  has_many :posts, through: :post_editors

  # Validations
  validates :name, presence: true
end
