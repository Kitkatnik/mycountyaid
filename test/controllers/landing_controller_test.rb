require "test_helper"

class LandingControllerTest < ActionDispatch::IntegrationTest
  test "should get root path" do
    get root_url
    assert_response :success
    assert_select "h1", "MyCountyAid"
  end
end
