class ServicesController < ApplicationController

  def index
    @services = Service.published

    if params[:search].present?
      @services = @services.where(
        "title ILIKE ? OR description ILIKE ?",
        "%#{params[:search]}%",
        "%#{params[:search]}%"
      )
    end
  end

  def show
    @service = Service.find(params[:id])
  end
end