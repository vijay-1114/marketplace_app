class OrdersController < ApplicationController
  before_action :authenticate_user!

  def index
    @orders = current_user.buyer_orders
  end

  def create
    current_user.cart_items.each do |item|

      Order.create!(
        buyer: current_user,
        seller: item.service.user,
        service: item.service,
        price: item.service.price,
        status: :pending
      )

    end

    current_user.cart_items.destroy_all

    redirect_to orders_path,
                notice: "Order placed successfully."
  end

  def show
    @order = current_user.buyer_orders.find(params[:id])
  end
end