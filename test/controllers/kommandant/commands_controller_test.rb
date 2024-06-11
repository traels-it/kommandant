require "test_helper"

class CommandsControllerTest < ActionDispatch::IntegrationTest
  before do
    sign_in(users(:not_admin))
  end

  let(:find_user) { kommandant_commands(:find_user) }

  describe "#index" do
    it "lists all commands" do
      get kommandant.commands_path

      assert_response :success
      assert_select "table tbody tr", count: Kommandant::Command.count
    end
  end

  describe "#new" do
    it "shows a form to create a new command" do
      get kommandant.new_command_path

      assert_response :success
      assert_select "form[action='#{kommandant.commands_path}']" do
        assert_select "input[name='command[icon]']"
        assert_select "input[name='command[path]']"
        assert_select "select[name='command[http_method]']"
        assert_select "select[name='command[resource_class]']"
        assert_select "input[name='command[redirect_path]']"
        assert_select "input[name='command[search_result_text_method]']"
        assert_select "input[name='command[admin_only]']"
      end
    end
  end

  describe "#create" do
    it "creates a new command" do
      translation_params = {"en" => {"name" => "Edit user", "placeholder" => "Search by name"}, "da" => {"name" => "Rediger bruger", "placeholder" => "Søg på navn"}}

      assert_difference -> { Kommandant::Command.count }, 1 do
        post kommandant.commands_path, params: {command: {icon: "icon", http_method: "get", resource_class: "User", redirect_path: "/users/:id/edit", search_result_text_method: "name", translations: translation_params}}
      end
      command = Kommandant::Command.last

      assert_equal "icon", command.icon
      assert_equal "get", command.http_method
      assert_equal "User", command.resource_class
      assert_equal "/users/:id/edit", command.redirect_path
      assert_equal "name", command.search_result_text_method
      assert_equal translation_params, command.translations
    end
  end

  describe "#show" do
    it "shows a back button" do
      get kommandant.command_path(find_user)

      assert_select "a.kommandant-inline-flex", text: "Find user", href: kommandant.searches_path
    end

    it "shows a new search form" do
      get kommandant.command_path(find_user)

      assert_select "form[action='#{kommandant.command_searches_path(find_user)}']" do
        assert_select "input", name: "query", placeholder: "Søg på kundenavn, nummerplade eller id"
      end
    end

    it "adds the command to the current user's recent searches (requires kredis)" do
      user = users(:not_admin)
      assert_difference -> { user.recent_commands.elements.count }, 1 do
        get kommandant.command_path(find_user)

        assert_equal find_user.id.to_s, user.recent_commands.elements.first
      end
    end

    it "works even when the application is not setup with recent commands" do
      Kommandant.config.recent_commands.enabled = false

      get kommandant.command_path(find_user)

      assert_response :success

      Kommandant.config.recent_commands.enabled = true
    end
  end

  describe "#edit" do
    it "shows a form to edit a command" do
      get kommandant.edit_command_path(find_user)

      assert_response :success
      assert_select "form[action='#{kommandant.command_path(find_user)}']" do
        assert_select "input[name='command[icon]']"
        assert_select "input[name='command[path]']"
        assert_select "select[name='command[http_method]']"
        assert_select "select[name='command[resource_class]']"
        assert_select "input[name='command[redirect_path]']"
        assert_select "input[name='command[search_result_text_method]']"
        assert_select "input[name='command[admin_only]']"
      end
    end
  end

  describe "#update" do
    it "updates a command" do
      assert_changes -> { find_user.reload.icon }, to: "new_icon" do
        patch kommandant.command_path(find_user), params: {command: {icon: "new_icon"}}
      end
    end
  end

  describe "#destroy" do
    it "destroys a command" do
      skip "for some reason this remains deleted in later tests"

      assert_difference -> { Kommandant::Command.count }, -1 do
        delete kommandant.command_path(find_user)
      end
    end
  end
end
