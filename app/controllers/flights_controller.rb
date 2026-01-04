class FlightsController < ApplicationController
  before_action :set_flight, only: %i[ show edit update destroy ]
  before_action :authenticate_user!
  before_action :authorize_admin!, except: [:index, :show]

  # GET /flights or /flights.json
  def index
    @flights = Flight.all

    # Filter by Origin
    if params[:origin].present?
      @flights = @flights.where("origin LIKE ?", "%#{params[:origin]}%")
    end

    # Filter by Destination
    if params[:destination].present?
      @flights = @flights.where("destination LIKE ?", "%#{params[:destination]}%")
    end

    # Filter by Departure Date
    if params[:departure_date].present?
      # We cast the departure_time to a date to match the search input
      @flights = @flights.where("DATE(departure_time) = ?", params[:departure_date])
    end

    @flights = @flights.order(departure_time: :asc)
  end

  # GET /flights/1 or /flights/1.json
  def show
  end

  # GET /flights/new
  def new
    @flight = Flight.new
  end

  # GET /flights/1/edit
  def edit
  end

  # POST /flights or /flights.json
  def create
    @flight = Flight.new(flight_params)

    respond_to do |format|
      if @flight.save
        format.html { redirect_to @flight, notice: "Flight was successfully created." }
        format.json { render :show, status: :created, location: @flight }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @flight.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /flights/1 or /flights/1.json
  def update
    respond_to do |format|
      if @flight.update(flight_params)
        format.html { redirect_to @flight, notice: "Flight was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @flight }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @flight.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /flights/1 or /flights/1.json
  def destroy
    @flight.destroy!

    respond_to do |format|
      format.html { redirect_to flights_path, notice: "Flight was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_flight
      @flight = Flight.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def flight_params
      params.expect(flight: [ :flight_number, :origin, :destination, :departure_time, :arrival_time, :total_seats ])
    end

    def authorize_admin!
      redirect_to root_path, alert: "Access denied" unless current_user.admin?
    end
  
end
