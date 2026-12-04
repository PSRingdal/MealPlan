require "test_helper"

class UserControllerTest < ActionDispatch::IntegrationTest
  test "user cannot delete another user's meal plan" do
    login_as users(:bob)
    meal_plan = meal_plans(:alice_plan)
     assert_difference("MealPlan.count", 0) do
      delete meal_plan_url(meal_plan)
    end
  end

  test "guest cannot access meal plan page " do
    get meal_plans_url
    assert_redirected_to new_user_session_url
  end

  test "guest cannot access recipe page " do
    get recipes_url
    assert_redirected_to new_user_session_url
  end

  test "guest cannot access saved recipe page " do
    get recipes_saved_url
    assert_redirected_to new_user_session_url
  end
end
