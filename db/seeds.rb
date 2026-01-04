more_flights = [
  {
    flight_number: "AI-305",
    origin: "Mumbai",
    destination: "Bangalore",
    departure_time: Time.now + 5.days,
    arrival_time: Time.now + 5.days + 1.5.hours,
    total_seats: 160
  },
  {
    flight_number: "AI-410",
    origin: "Delhi",
    destination: "Mumbai",
    departure_time: Time.now + 6.days,
    arrival_time: Time.now + 6.days + 2.hours,
    total_seats: 180
  },
  {
    flight_number: "IND-520",
    origin: "Chennai",
    destination: "Hyderabad",
    departure_time: Time.now + 7.days,
    arrival_time: Time.now + 7.days + 1.25.hours,
    total_seats: 140
  },
  {
    flight_number: "GO-115",
    origin: "Pune",
    destination: "Delhi",
    departure_time: Time.now + 8.days,
    arrival_time: Time.now + 8.days + 2.hours,
    total_seats: 170
  },
  {
    flight_number: "VST-660",
    origin: "Hyderabad",
    destination: "Bangalore",
    departure_time: Time.now + 9.days,
    arrival_time: Time.now + 9.days + 1.5.hours,
    total_seats: 150
  },
  {
    flight_number: "AI-890",
    origin: "Jaipur",
    destination: "Delhi",
    departure_time: Time.now + 10.days,
    arrival_time: Time.now + 10.days + 0.75.hours,
    total_seats: 100
  },
  {
    flight_number: "IND-777",
    origin: "Mumbai",
    destination: "Pune",
    departure_time: Time.now + 11.days,
    arrival_time: Time.now + 11.days + 0.75.hours,
    total_seats: 90
  },
  {
    flight_number: "GO-908",
    origin: "Bangalore",
    destination: "Chennai",
    departure_time: Time.now + 12.days,
    arrival_time: Time.now + 12.days + 1.hour,
    total_seats: 130
  },
  {
    flight_number: "AI-640",
    origin: "Delhi",
    destination: "Hyderabad",
    departure_time: Time.now + 13.days,
    arrival_time: Time.now + 13.days + 2.25.hours,
    total_seats: 180
  },
  {
    flight_number: "VST-432",
    origin: "Pune",
    destination: "Mumbai",
    departure_time: Time.now + 14.days,
    arrival_time: Time.now + 14.days + 0.75.hours,
    total_seats: 100
  },
  {
    flight_number: "IND-888",
    origin: "Chennai",
    destination: "Delhi",
    departure_time: Time.now + 15.days,
    arrival_time: Time.now + 15.days + 2.5.hours,
    total_seats: 190
  },
  {
    flight_number: "GO-222",
    origin: "Hyderabad",
    destination: "Pune",
    departure_time: Time.now + 16.days,
    arrival_time: Time.now + 16.days + 1.5.hours,
    total_seats: 120
  },
  {
    flight_number: "AI-555",
    origin: "Mumbai",
    destination: "Jaipur",
    departure_time: Time.now + 17.days,
    arrival_time: Time.now + 17.days + 1.25.hours,
    total_seats: 110
  },
  {
    flight_number: "IND-999",
    origin: "Bangalore",
    destination: "Delhi",
    departure_time: Time.now + 18.days,
    arrival_time: Time.now + 18.days + 2.5.hours,
    total_seats: 200
  },
  {
    flight_number: "GO-777",
    origin: "Jaipur",
    destination: "Mumbai",
    departure_time: Time.now + 19.days,
    arrival_time: Time.now + 19.days + 1.75.hours,
    total_seats: 140
  }
]

more_flights.each do |flight|
  Flight.create!(flight)
end
