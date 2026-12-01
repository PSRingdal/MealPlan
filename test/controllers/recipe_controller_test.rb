require "test_helper"

class RecipeControllerTest < ActionDispatch::IntegrationTest
 test "should save a recipe" do
  login_as users(:bob)

  assert_difference("Recipe.count", 1) do
      post save_recipe_url(52840)
  end

  recipe = Recipe.find_by(external_id: 52840)
  assert_not_nil(recipe)
  assert_equal(true, recipe.saved)
 end

 test "should unsave recipe through json request" do
  bob = users(:bob)
  Recipe.create(title: "Fettuccine Alfredo", external_id: 53064, user_id: bob.id, saved: true)
  recipe = Recipe.find_by(external_id: 53064)

  login_as users(:bob)

  assert_difference("Recipe.count", 0) do
    post unsave_recipe_url(recipe.external_id), as: :json
  end

  recipe = Recipe.find_by(external_id: 53064)
  assert_not_nil(recipe)
  assert_equal(false, recipe.saved)
  assert_equal "application/json", @response.media_type
 end

  test "should unsave recipe through html request" do
  bob = users(:bob)
  recipe = Recipe.create(title: "Broccoli & Stilton soup", external_id: 52848, user_id: bob.id, saved: true)

  login_as users(:bob)

  assert_difference("Recipe.count", 0) do
    post unsave_recipe_url(recipe)
  end

  recipe = Recipe.find_by(external_id: 52848)
  assert_not_nil(recipe)
  assert_equal(false, recipe.saved)
  assert_equal "text/html", @response.media_type
 end

 test "should show recipe" do
  login_as users(:bob)

   recipe = recipes(:beef_stew)
   get recipe_url(recipe.external_id)
   assert_response :success
 end

 test "should show recipes index" do
  login_as users(:bob)

  get recipes_url
  assert_response :success
end

test "should return turbo stream response for review" do
  login_as users(:bob)
  post recipes_review_url, params: { meal_ids: [ "53334" ] }, xhr: true
  assert_response :success
  assert_equal "text/vnd.turbo-stream.html", @response.media_type
end
end
