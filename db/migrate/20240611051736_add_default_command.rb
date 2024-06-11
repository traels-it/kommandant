class AddDefaultCommand < ActiveRecord::Migration[7.1]
  def change
    Kommandant::Command.create(
      icon: "kommandant",
      path: Kommandant::Engine.routes.url_helpers.commands_path,
      http_method: "get",
      translations: {"da" => {"name" => "Kommandoer"}, "en" => {"name" => "Commands"}}
    )
  end
end
