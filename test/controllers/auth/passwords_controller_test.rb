require "test_helper"

module Auth
  class PasswordsControllerTest < ActionDispatch::IntegrationTest
    setup { @user = User.take }

    test "new" do
      get new_auth_password_path
      assert_response :success
    end

    test "edit" do
      get edit_auth_password_path(@user.password_reset_token)
      assert_response :success
    end

    test "edit with invalid password reset token" do
      get edit_auth_password_path("invalid token")
      assert_redirected_to new_auth_password_path
    end

    test "update" do
      assert_changes -> { @user.reload.password_digest } do
        put auth_password_path(@user.password_reset_token), params: { password: "new", password_confirmation: "new" }
        assert_redirected_to new_auth_session_path
      end
    end

    test "update with non matching passwords" do
      token = @user.password_reset_token
      assert_no_changes -> { @user.reload.password_digest } do
        put auth_password_path(token), params: { password: "no", password_confirmation: "match" }
        assert_redirected_to edit_auth_password_path(token)
      end
    end
  end
end
