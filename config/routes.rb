



















require "sidekiq/web"

Rails.application.routes.draw do


  mount Sidekiq::Web => "/sidekiq" # access it at http://localhost:3000/sidek


  resources :messages
  resources :conversations
  resources :groups

  # mount Searchjoy::Engine, at: "searchjoy"
  # config/routes.rb
  get '/.well-known/appspecific/com.chrome.devtools.json', to: ->(_) { [204, {}, ['']] }

  get "wishlists/index"

  resource :session
  resources :passwords, param: :token
  # ...
  root "products#index"

  resources :products do
    get :recommended_products, on: :collection
  end

  resources :orders,controller: "orders"

  get "profile", to: "users#show" 
  resource :wishlist, only: [:show], controller: "wishlists" do
    resources :items, only: [:create, :destroy], controller: "wishlists"
  end

  resources :payments

 
   post "conversions/:id/track_duration", to: "conversions#track_duration"
   get "friend_list", to: "conversations#friend_list"
   post "send_to_users", to: "messages#send_to_users"

end
