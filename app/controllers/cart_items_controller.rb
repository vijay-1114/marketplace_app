class CartItemsController < ApplicationController
  before_action :authenticate_user!

  def index
    @cart_items = current_user.cart_items.includes(:service)

    @total = @cart_items.sum do |item|
      item.service.price
    end
  end

  def create
    service = Service.find(params[:service_id])

    current_user.cart_items.find_or_create_by(
      service: service
    )

    redirect_to cart_items_path,
                notice: "Added to cart."
  end

  def destroy
    cart_item = current_user.cart_items.find(params[:id])

    cart_item.destroy

    redirect_to cart_items_path,
                notice: "Removed from cart."
  end
end