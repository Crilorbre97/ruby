class UsersController < ApplicationController
  def seller_profile
    @user = User.find(params[:id])
    @products = FilterProducts.new().call({ user_id: params[:id] }).page(params[:page]).load_async
    @purchases_count = Purchase.left_joins(:product).where(product: { user_id: @user.id }).load_async.count
    @ratings = Rating.joins(purchase: :product).where(products: { user_id: @user.id }).page(params[:page]).load_async
    @avg_score = Rating.joins(purchase: :product).where(products: { user_id: @user.id }).load_async.average(:score)
  end
end
