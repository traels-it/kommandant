module Kommandant
  class Command < ApplicationRecord
    include MeiliSearch::Rails
  
    meilisearch do
      attribute :name
    end

    def placeholder
    end
  end
end
