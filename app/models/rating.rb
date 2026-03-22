# == Schema Information
#
# Table name: ratings
#
#  id          :bigint           not null, primary key
#  comment     :text             not null
#  score       :integer          not null
#  created_at  :datetime         not null
#  updated_at  :datetime         not null
#  author_id   :bigint           not null
#  purchase_id :bigint           not null
#
# Indexes
#
#  index_ratings_on_author_id    (author_id)
#  index_ratings_on_purchase_id  (purchase_id)
#
# Foreign Keys
#
#  fk_rails_...  (author_id => users.id)
#  fk_rails_...  (purchase_id => purchases.id)
#
class Rating < ApplicationRecord
  belongs_to :purchase
  belongs_to :author, class_name: "User", default: -> { Current.user }

  validates :comment, presence: true, length: { minimum: 3 }
  validates :score, presence: true, numericality: { only_integer: true, greater_than: 0, less_than: 6 }
end
