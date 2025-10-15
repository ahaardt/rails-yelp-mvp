class RestaurantsController < ApplicationController

  before_action :set_restaurant, only: [:show, :rating]
  def index
    @restaurants = Restaurant.all
  end

  def show
  end

  def rating
  @ratings = @restaurant.ratings
  end


  private

  def set_restaurant
    @restaurant = Restaurant.find(params[:id])
  end

end
