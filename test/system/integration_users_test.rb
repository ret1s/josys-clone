require "application_system_test_case"

class IntegrationUsersTest < ApplicationSystemTestCase
  setup do
    @integration_user = integration_users(:one)
  end

  test "visiting the index" do
    visit integration_users_url
    assert_selector "h1", text: "Integration users"
  end

  test "should create integration user" do
    visit integration_users_url
    click_on "New integration user"

    click_on "Create Integration user"

    assert_text "Integration user was successfully created"
    click_on "Back"
  end

  test "should update Integration user" do
    visit integration_user_url(@integration_user)
    click_on "Edit this integration user", match: :first

    click_on "Update Integration user"

    assert_text "Integration user was successfully updated"
    click_on "Back"
  end

  test "should destroy Integration user" do
    visit integration_user_url(@integration_user)
    click_on "Destroy this integration user", match: :first

    assert_text "Integration user was successfully destroyed"
  end
end
