require "test_helper"

class RatingsControllerTest < ActionDispatch::IntegrationTest
  def setup
    login_user
    @purchase = purchases(:sara_purchase_call_of_duty)
  end

  test "get new rating" do
    get new_purchase_rating_url(@purchase)
    assert_response :success
  end

  test "post create new rating ok" do
    assert_difference("Rating.count", 1) do
      post purchase_ratings_url(@purchase), params: {
        rating: {
          comment: "Producto en muy buen estado",
          score: 4
        }
      }
    end

    assert_equal @controller.instance_variable_get(:@rating).valid?, true
    assert_response :redirect
  end

  test "post create new rating error" do
    assert_difference("Rating.count", 0) do
      post purchase_ratings_url(@purchase), params: {
        rating: {
          comment: "",
          score: ""
        }
      }
    end

    assert_equal @controller.instance_variable_get(:@rating).valid?, false
    assert_response :unprocessable_entity
  end
end
