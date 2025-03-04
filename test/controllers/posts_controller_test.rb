require "test_helper"

class PostsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    # get posts_index_url
    get posts_url
    assert_response :success
  end
end
