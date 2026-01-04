class BookingsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_booking, only: [ :show, :destroy ]


  # GET /bookings or /bookings.json
  def index
    @bookings = current_user.bookings.includes(:flight)

    # Search Logic: Filter by flight number or seat number
    if params[:query].present?
      @bookings = @bookings.joins(:flight).where(
        "flights.flight_number LIKE ? OR seat_number LIKE ?",
        "%#{params[:query]}%", "%#{params[:query]}%"
      )
    end

    @bookings = @bookings.order(created_at: :desc)
  end

  # GET /bookings/1 or /bookings/1.json
  def show
    @booking = current_user.bookings.includes(:flight).find(params[:id])
  end

  # GET /bookings/new
  def new
    @flight = Flight.find(params[:flight_id])
    @booking = Booking.new
  end

  # GET /bookings/1/edit
  def edit
  end

  # POST /bookings or /bookings.json
  def create
    @flight = Flight.find(booking_params[:flight_id])
    @booking = current_user.bookings.new(
      flight: @flight,
      seat_number: booking_params[:seat_number]
    )

    respond_to do |format|
      if @booking.save
        format.html { redirect_to @booking, notice: "Booking was successfully created." }
        format.json { render :show, status: :created, location: @booking }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @booking.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /bookings/1 or /bookings/1.json
  def update
    respond_to do |format|
      if @booking.update(booking_params)
        format.html { redirect_to @booking, notice: "Booking was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @booking }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @booking.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /bookings/1 or /bookings/1.json
  def destroy
    @booking.destroy!

    respond_to do |format|
      format.html { redirect_to bookings_path, notice: "Booking was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_booking
      @booking = current_user.bookings.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def booking_params
      params.require(:booking).permit(:flight_id, :seat_number)
    end
end
