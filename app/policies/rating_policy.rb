class RatingPolicy < ApplicationPolicy
  def new?
    !Rating.where(purchase_id: record.purchase.id, author_id: user.id).exists?
  end

  def create?
    !Rating.where(purchase_id: record.purchase.id, author_id: user.id).exists?
  end
end
