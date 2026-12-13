require "test_helper"

class UsersControllerTest < ActionDispatch::IntegrationTest
  test "shows the form_with form by default" do
    get new_user_url
    assert_response :success
    assert_select "form[action='/users'] input[name='user[email]'][placeholder='example@example.com']"
    assert_select "label", "Your user name here"
  end

  test "can show the plain HTML form with its own CSRF token" do
    get new_user_url(version: "html")
    assert_response :success
    assert_select "form[accept-charset='UTF-8'][data-turbo='false']"
    assert_select "input[type=hidden][name=authenticity_token]"
    assert_select "input[type=password][name='user[password]']"
  end

  test "creates a user and goes back to a blank form" do
    assert_difference("User.count") do
      post users_url, params: { user: { username: "thor", email: "thor@example.com", password: "hammer" } }
    end
    assert_redirected_to new_user_url
    follow_redirect!
    assert_select "#notice", "Saved thor."
    assert_select "input[name='user[username]']:not([value])"
  end

  test "shows the errors and keeps what was typed when saving fails" do
    assert_no_difference("User.count") do
      post users_url, params: { user: { username: "loki", email: "", password: "" } }
    end
    assert_response :unprocessable_entity
    assert_select "#error_explanation li", "Email can't be blank"
    assert_select "input[name='user[username]'][value='loki']"
  end

  test "the edit form sends a PATCH request" do
    get edit_user_url(users(:odin))
    assert_response :success
    assert_select "input[name=_method][value=patch]"
  end

  test "updates a user" do
    patch user_url(users(:odin)), params: { user: { email: "allfather@example.com" } }
    assert_redirected_to new_user_url
    assert_equal "allfather@example.com", users(:odin).reload.email
  end

  test "does not update a user with a blank username" do
    patch user_url(users(:odin)), params: { user: { username: "" } }
    assert_response :unprocessable_entity
    assert_select "#error_explanation li", "Username can't be blank"
  end
end
