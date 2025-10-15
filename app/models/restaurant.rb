class Restaurant < ApplicationRecord
  has_many :ratings, dependent: :destroy
  validates :name, :address, :phone_number, presence: true
  validates :category, inclusion: { in: %w[chinese italian japanese french belgian] }
end
