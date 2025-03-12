require "test_helper"

class SwimlanesControllerTest < ActionDispatch::IntegrationTest
  test "should get create" do
    get swimlanes_create_url
    assert_response :success
  end

  test "should get show" do
    get swimlanes_show_url
    assert_response :success
  end

  test "should get update" do
    get swimlanes_update_url
    assert_response :success
  end

  test "should get destroy" do
    get swimlanes_destroy_url
    assert_response :success
  end
end
