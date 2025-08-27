Rails.application.routes.draw do
  resources :restaurants, only: %i[index show new create] do
    resources :reviews, only: [:create]   # <- precisa do GET new
  end
end
