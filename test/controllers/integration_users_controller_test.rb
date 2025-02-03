require "test_helper"

class IntegrationUsersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @integration_user = integration_users(:one)
  end

  test "should get index" do
    get integration_users_url
    assert_response :success
  end

  test "should get new" do
    get new_integration_user_url
    assert_response :success
  end

  test "should create integration_user" do
    assert_difference("IntegrationUser.count") do
      post integration_users_url, params: { integration_user: {} }
    end

    assert_redirected_to integration_user_url(IntegrationUser.last)
  end

  test "should show integration_user" do
    get integration_user_url(@integration_user)
    assert_response :success
  end

  test "should get edit" do
    get edit_integration_user_url(@integration_user)
    assert_response :success
  end

  test "should update integration_user" do
    patch integration_user_url(@integration_user), params: { integration_user: {} }
    assert_redirected_to integration_user_url(@integration_user)
  end

  test "should destroy integration_user" do
    assert_difference("IntegrationUser.count", -1) do
      delete integration_user_url(@integration_user)
    end

    assert_redirected_to integration_users_url
  end
end
