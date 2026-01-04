class Flight < ApplicationRecord
    has_many :bookings, dependent: :destroy

    validates :flight_number, :origin, :destination, presence: true
    validates :total_seats, numericality: { greater_than: 0 }
end
