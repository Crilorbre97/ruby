class AddNotNullConstraintsToRating < ActiveRecord::Migration[7.2]
  def change
    change_column_null :ratings, :comment, false
    change_column_null :ratings, :score, false
  end
end
