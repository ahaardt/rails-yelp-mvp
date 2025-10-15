class RatingsController < ApplicationController
  before_action :set_restaurant, only: [:create]
  def new
    @restaurant = Restaurant.find(params[:restaurant_id])
    @rating = Rating.new
  end

  def create
    @rating = Rating.new(rating_params)
    @rating.restaurant = @restaurant
    @rating.save
    redirect_to restaurant_path (@restaurant)
  end


  private
  def set_restaurant
    @restaurant = Restaurant.find(params[:restaurant_id])
  end


  def rating_params
    params.require(:rating).permit(:rating, :content)
  end
end
