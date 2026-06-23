# app/controllers/sellers_controller.rb

class SellersController < ApplicationController

  def show
    @seller = User.seller.find(params[:id])

    @services =
      @seller.services.published
  end
end