Rails.application.routes.draw do
  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Render's health check (healthCheckPath in render.yaml) and the Docker HEALTHCHECK use it.
  get "up" => "rails/health#show", as: :rails_health_check

  devise_for :users

  mount ActionCable.server => "/cable"

  root "parties#index"

  # Routes for the Party resource:
  post("/insert_party", { :controller => "parties", :action => "create" })
  get("/parties", { :controller => "parties", :action => "index" })
  get("/parties/:path_id", { :controller => "parties", :action => "show" })
  post("/modify_party/:path_id", { :controller => "parties", :action => "update" })
  get("/delete_party/:path_id", { :controller => "parties", :action => "destroy" })

  # Routes for the Guest resource:
  post("/insert_guest", { :controller => "guests", :action => "create" })
  get("/guests", { :controller => "guests", :action => "index" })
  get("/guests/:path_id", { :controller => "guests", :action => "show" })
  post("/modify_guest/:path_id", { :controller => "guests", :action => "update" })
  get("/delete_guest/:path_id", { :controller => "guests", :action => "destroy" })
  get("/be_guest/:path_id", { :controller => "guests", :action => "identify" })
  get("/forget_guest/:path_id", { :controller => "guests", :action => "forget" })

  # Routes for the Item resource:
  post("/insert_item", { :controller => "items", :action => "create" })
  get("/items", { :controller => "items", :action => "index" })
  get("/items/:path_id", { :controller => "items", :action => "show" })
  post("/modify_item/:path_id", { :controller => "items", :action => "update" })
  get("/delete_item/:path_id", { :controller => "items", :action => "destroy" })
  post("/claim_item/:path_id", { :controller => "items", :action => "claim" })
  post("/release_item/:path_id", { :controller => "items", :action => "release" })
end
