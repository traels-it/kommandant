Kommandant::Engine.routes.draw do
  resources :searches, only: [:index, :new]
  resources :commands do
    resource :searches, module: :commands, only: [:show]
  end
end
