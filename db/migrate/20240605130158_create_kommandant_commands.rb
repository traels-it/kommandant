class CreateKommandantCommands < ActiveRecord::Migration[7.1]
  def change
    create_table :kommandant_commands do |t|
      t.string :icon
      t.string :path
      t.string :http_method
      t.string :resource_class
      t.string :redirect_path
      t.string :search_result_text_method
      t.boolean :admin_only, default: false
      if t.respond_to?(:jsonb)
        t.jsonb :translations
      else
        t.json :translations
      end

      t.timestamps
    end
  end

  Kommandant::Command.create(
    icon: "kommandant",
    path: Kommandant::Engine.routes.url_helpers.commands_path,
    http_method: "get",
    translations: {"da" => {"name" => "Kommandoer"}, "en" => {"name" => "Commands"}}
  )
end
