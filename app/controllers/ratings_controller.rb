class RatingsController < ApplicationController
  def new
    @purchase = Purchase.find(params[:purchase_id])
    @rating = @purchase.build_rating
    authorize @rating
  end

  def create
    @purchase = Purchase.find(params[:purchase_id])
    @rating = @purchase.build_rating(rating_params)
    authorize @rating

    if @rating.save
      redirect_to @purchase
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def rating_params
    params.require(:rating).permit(:comment, :score)
  end
end
