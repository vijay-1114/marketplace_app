class Seller::OrdersController < ApplicationController
  before_action :authenticate_user!
  before_action :require_seller

  def index
    @orders = current_user.seller_orders
                          .includes(:buyer, :service)
                          .order(created_at: :desc)
  end

  def show
    @order = current_user.seller_orders.find(params[:id])
  end

  def update
    @order =
      current_user.seller_orders.find(params[:id])

    if params[:order][:delivered_files]

      @order.delivered_files.attach(
        params[:order][:delivered_files]
      )

      @order.update(
        status: :delivered,
        delivery_notes:
          params[:order][:delivery_notes]
      )

      redirect_to seller_orders_path,
                  notice: "Order delivered."

    else

      @order.update(status: params[:status])

      redirect_to seller_orders_path
    end
  end

  private

  def require_seller
    redirect_to root_path unless current_user.seller?
  end
end