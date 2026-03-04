class RestaurantsController < ApplicationController
  # GET "restaurants"
  def index
    @restaurants = Restaurant.all
  end

  # GET "restaurants/38"
def show
  @restaurant = Restaurant.find(params[:id])
  @review = Review.new # This allows the form to appear on the show page
end


  # GET "restaurants/new"
  def new
    @restaurant = Restaurant.new
  end

  # POST "restaurants"
  def create
    @restaurant = Restaurant.new(restaurant_params)
    if @restaurant.save
      # Redirect to the show view of the newly created restaurant
      redirect_to restaurant_path(@restaurant)
    else
      # Re-render the form with error messages (status 422)
      render :new, status: :unprocessable_entity
    end
  end

  private

  # Strong parameters to strictly define which fields are allowed
  def restaurant_params
    params.require(:restaurant).permit(:name, :address, :phone_number, :category)
  end
end
