require "test_helper"

class UserTest < ActiveSupport::TestCase
  def setup
    @user = User.new(name: "Oanaa", email: "oanamirea@gmail.com",
                     password: "parola123", password_confirmation: "parola123")
  end

  test "should_be_valid" do
    assert @user.valid?
  end

  test "name_should_be_valid" do
    @user.name = "    "
    assert_not @user.valid?
  end

  test "email_should_be_valid" do
    @user.email = "    "
    assert_not @user.valid?
  end

  test "name_should_not_be_too_long" do
    @user.name = "a" * 51
    assert_not @user.valid?
  end

  test "email_should_not_be_too_long" do
    @user.email = "a" * 256 + "@example.com"
    assert_not @user.valid?
  end

  test "email_validation_should_accept_valid_addresses" do
    valid_addresses = %w[oana@gmail.com oana@oana.COM oana@yahoo.gmail.com]
    valid_addresses.each do |valid_address|
      @user.email = valid_address
      assert @user.valid? "#{@user.email} is valid"
    end
  end

  test "email_validation_should_reject_invalid_addresses" do
    invalid_addresses = %w[oana@gmail,com oana.oana oana@yahoo@gmail]
    invalid_addresses.each do |invalid_address|
      @user.email = invalid_address
      assert_not @user.valid? "#{@user.email} is invalid"
    end
  end

  test "email_address_should_be_unique" do
    @user2 = @user.dup
    @user.save
    assert_not @user2.valid?
  end
end
