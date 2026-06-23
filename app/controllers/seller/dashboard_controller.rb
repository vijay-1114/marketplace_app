class Seller::DashboardController < ApplicationController
  before_action :authenticate_user!
  before_action :require_seller

  def index
    @services = current_user.services
  end

  private

  def require_seller
    redirect_to root_path unless current_user.seller?
  end
end