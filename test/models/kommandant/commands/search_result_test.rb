require "test_helper"

module Kommandant
  class Commands::SearchResultTest < ActiveSupport::TestCase
    setup do
      @user = User.new(id: 1, name: "Isaiah Wiegand")
    end

    test "path is inferable from the resource class to be used for further redirecting" do
      command = kommandant_commands(:find_user)

      search_result = Kommandant::Commands::SearchResult.new(command: command, resource: @user)

      assert_equal "/users/#{@user.id}", search_result.path
    end

    test "path returns an explicitly defined redirect_path" do
      command = kommandant_commands(:imitate_user)

      search_result = Kommandant::Commands::SearchResult.new(command: command, resource: @user)

      assert_equal "/become/#{@user.id}", search_result.path
    end

    test "name translates the text to use for a search result" do
      command = kommandant_commands(:imitate_user)

      search_result = Kommandant::Commands::SearchResult.new(command: command, resource: @user)

      assert_equal @user.name, search_result.name
    end
  end
end
