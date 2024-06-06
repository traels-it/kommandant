module Kommandant
  class Commands::SearchResult
    def initialize(command:, resource:)
      @command = command
      @resource = resource
    end

    attr_reader :resource
    delegate :icon, to: :command

    def name
      if command.translator.exists?(I18n.locale, "result_text")
        translator.translate(I18n.locale, "result_text")
      else
        indexed_attribute_for(resource, command.search_result_text_method)
      end
    end

    def path
      return command.redirect_path.gsub(":id", resource.id.to_s) if command.redirect_path

      "/#{command.resource_class.downcase.pluralize}/#{resource.id}"
    end

    def http_method
      :get
    end

    private

    attr_reader :command, :translator

    def indexed_attribute_for(resource, text_key)
      resource.meilisearch_settings.get_attributes(resource)[text_key]
    end
  end
end
