class ReviewsController < ApplicationController
  before_action :authenticate_user!

  def new
    @order =
      current_user.buyer_orders.find(params[:order_id])

    @review =
      @order.build_review
  end

  def create
    @order =
      current_user.buyer_orders.find(params[:order_id])

    @review =
      @order.build_review(review_params)

    @review.user = current_user
    @review.service = @order.service

    if @review.save
      redirect_to orders_path,
                  notice: "Review submitted."
    else
      render :new,
             status: :unprocessable_entity
    end
  end

  private

  def review_params
    params.require(:review)
          .permit(
            :rating,
            :comment
          )
  end
end