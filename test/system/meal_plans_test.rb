require "application_system_test_case"

class MealPlansTest < ApplicationSystemTestCase
  test "should create meal plan with a recipe" do
    login_as users(:bob)
    visit recipes_url
    within(".card", text: "Broccoli & Stilton soup") do
      click_on "Add to plan"
    end

    click_on "Your plan"

    assert_text "Broccoli & Stilton soup"

    click_on "Build your plan"

    date = Date.current

    fill_in "Select date", with: date
    click_on "Build Plan"

    assert_text Date.current.strftime("%a %d %b"), wait: 10
    assert_text "Broccoli & Stilton soup"
  end
end
