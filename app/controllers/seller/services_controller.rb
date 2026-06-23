class Seller::ServicesController < ApplicationController
  before_action :authenticate_user!
  before_action :require_seller

  def index
    @services = current_user.services
  end

  def new
    @service = current_user.services.new
  end

  def average_rating
    reviews.average(:rating).to_f.round(1)
  end

  def create
    @service = current_user.services.new(service_params)

    if @service.save
      redirect_to seller_services_path,
                  notice: "Service created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @service = current_user.services.find(params[:id])
  end

  def update
    @service = current_user.services.find(params[:id])

    if @service.update(service_params)
      redirect_to seller_services_path,
                  notice: "Service updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @service = current_user.services.find(params[:id])

    @service.destroy

    redirect_to seller_services_path,
                notice: "Service deleted successfully."
  end

  private

  def require_seller
    unless current_user.seller?
      redirect_to root_path,
                  alert: "Access denied."
    end
  end
  
  def service_params
    params.require(:service).permit(
      :title,
      :description,
      :price,
      :delivery_days,
      :status,
      images: []
    )
  end
end
