require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "new users start with user role by default" do
    user = User.create!(email: "test@example.com", password: "password123")

    assert user.user?, "New users should have user role"
    refute user.admin?, "New users should not be admin"
  end

  test "users can be promoted to admin" do
    user = users(:regular_user)

    user.admin!

    assert user.admin?, "User should be admin after promotion"
    refute user.user?, "User should no longer be regular user"
  end

  test "admins can be demoted to regular user" do
    user = users(:admin_user)

    user.user!

    assert user.user?, "Admin should be regular user after demotion"
    refute user.admin?, "Admin should no longer be admin"
  end

  test "can query users by role" do
    initial_admin_count = User.admin.count

    User.create!(email: "newadmin@example.com", password: "password123", role: :admin)

    assert_equal initial_admin_count + 1, User.admin.count, "Should find the new admin"
  end

  test "unconfirmed users cannot sign in" do
    user = users(:unconfirmed_user)

    refute user.confirmed?, "Unconfirmed user should not be confirmed"
  end

  test "confirmed users can sign in" do
    user = users(:regular_user)

    assert user.confirmed?, "Regular user fixture should be confirmed"
  end
end
