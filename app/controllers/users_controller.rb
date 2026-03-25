class UsersController < ApplicationController
  def seller_profile
    @user = User.find(params[:id])
    @products = FilterProducts.new().call({ user_id: params[:id] }).page(params[:page]).load_async
    @purchases_count = Product.left_joins(:purchase).where(user_id: Current.user.id).count
    @ratings = Rating.joins(purchase: :product).where(products: { user_id: @user.id }).page(params[:page])
    @avg_score = Rating.joins(purchase: :product).where(products: { user_id: @user.id }).average(:score)
  end
end
