class Booking < ApplicationRecord
  belongs_to :user
  belongs_to :flight

  validates :seat_number, presence: true
  validates :seat_number, uniqueness: { scope: :flight_id }
end
