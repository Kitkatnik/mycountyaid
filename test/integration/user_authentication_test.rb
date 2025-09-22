require "test_helper"

class UserAuthenticationTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  test "user can sign up with valid information" do
    assert_difference "User.count", 1 do
      post user_registration_path, params: {
        user: {
          email: "newuser@example.com",
          password: "password123",
          password_confirmation: "password123"
        }
      }
    end

    user = User.find_by(email: "newuser@example.com")
    assert_not user.confirmed?
    assert_redirected_to root_path
    follow_redirect!
    assert_match "confirmation link", response.body
  end

  test "user cannot sign up with invalid email" do
    assert_no_difference "User.count" do
      post user_registration_path, params: {
        user: {
          email: "invalid-email",
          password: "password123",
          password_confirmation: "password123"
        }
      }
    end

    assert_response :unprocessable_content
    assert_match "Email is invalid", response.body
  end

  test "user cannot sign up with short password" do
    assert_no_difference "User.count" do
      post user_registration_path, params: {
        user: {
          email: "test@example.com",
          password: "123",
          password_confirmation: "123"
        }
      }
    end

    assert_response :unprocessable_content
    assert_match "Password is too short", response.body
  end

  test "confirmed user can sign in" do
    user = users(:regular_user)

    post user_session_path, params: {
      user: {
        email: user.email,
        password: "password123"
      }
    }

    assert_redirected_to root_path
    follow_redirect!
    assert_match "Signed in successfully", response.body
  end

  test "unconfirmed user cannot sign in" do
    user = users(:unconfirmed_user)

    post user_session_path, params: {
      user: {
        email: user.email,
        password: "password123"
      }
    }

    assert_redirected_to new_user_session_path
    follow_redirect!
    assert_match "confirm your email", response.body
  end

  test "user can sign out" do
    user = users(:regular_user)
    sign_in user

    delete destroy_user_session_path

    assert_redirected_to root_path
    follow_redirect!
    assert_match "Signed out successfully", response.body
  end
end
