class Director < ApplicationRecord
  validates :name, :nationality, :status, presence: true
  validates :filmography_count, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :status, inclusion: { in: ["First-time", "Returning"] }
end
