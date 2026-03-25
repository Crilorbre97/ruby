class UsersController < ApplicationController
  def seller_profile
    @user = User.find(params[:id])
    @products = FilterProducts.new().call({ user_id: params[:id] }).page(params[:page]).load_async
    @purchases_count = Purchase.left_joins(:product).where(product: { user_id: @user.id }).count
    ratings_scope = Rating.joins(purchase: :product).where(products: { user_id: @user.id })
    @ratings = ratings_scope.page(params[:page]).load_async
    @avg_score = ratings_scope.average(:score)
  end
end
