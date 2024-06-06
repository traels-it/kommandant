module Kommandant
  class Command < ApplicationRecord
    include MeiliSearch::Rails
  
    meilisearch do
      attribute :translations
    end

    def name
      return "no translation for #{I18n.locale}.name in Meilisearch" unless translator.exists?(I18n.locale, "name")

      translator.translate(I18n.locale, "name")
    end

    def placeholder
      return unless translator.exists?(I18n.locale, "placeholder")

      translator.translate(I18n.locale, "placeholder")
    end

    def translator
      @translator ||= begin
        translator = I18n::Backend::KeyValue.new({})
        translations&.each_pair do |locale, data|
          translator.store_translations(locale, data)
        end
        translator
      end
    end
  end
end
