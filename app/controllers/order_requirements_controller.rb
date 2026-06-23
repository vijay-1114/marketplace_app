class OrderRequirementsController < ApplicationController
  before_action :authenticate_user!

  def new
    @order = current_user.buyer_orders.find(params[:order_id])

    @requirement =
      @order.build_order_requirement
  end

  def create
    @order = current_user.buyer_orders.find(params[:order_id])

    @requirement =
      @order.build_order_requirement(requirement_params)

    if @requirement.save
      redirect_to orders_path,
                  notice: "Requirements submitted."
    else
      render :new,
             status: :unprocessable_entity
    end
  end

  private

  def requirement_params
    params.require(:order_requirement)
          .permit(:details)
  end
end