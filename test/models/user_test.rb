require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "needs a username, email and password" do
    user = User.new
    assert_not user.valid?
    assert_equal [ "Username can't be blank", "Email can't be blank", "Password can't be blank" ],
                 user.errors.full_messages
  end

  test "is valid with all three" do
    assert User.new(username: "thor", email: "thor@example.com", password: "hammer").valid?
  end
end
