class ReviewsController < ApplicationController
  before_action :set_restaurant, only: %i[new create]

  # GET "restaurants/38/reviews/new"
  def new
    @review = Review.new
  end

  # POST "restaurants/38/reviews"
  def create
    @restaurant = Restaurant.find(params[:restaurant_id])
    @review = Review.new(review_params)
    @review.restaurant = @restaurant

    if @review.save
      redirect_to restaurant_path(@restaurant)
    else
      # We render the restaurant's show view if validation fails
      render "restaurants/show", status: :unprocessable_entity
    end
  end


  private

  def set_restaurant
    @restaurant = Restaurant.find(params[:restaurant_id])
  end

  def review_params
    # Added :rating here, otherwise it will be filtered out!
    params.require(:review).permit(:content, :rating)
  end
end
