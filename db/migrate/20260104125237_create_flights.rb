class CreateFlights < ActiveRecord::Migration[8.1]
  def change
    create_table :flights do |t|
      t.string :flight_number
      t.string :origin
      t.string :destination
      t.datetime :departure_time
      t.datetime :arrival_time
      t.integer :total_seats

      t.timestamps
    end
  end
end
