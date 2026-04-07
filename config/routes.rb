Rails.application.routes.draw do

  post "/create_index", to: "elasticsearch#create_index"
  post "/import_data", to: "elasticsearch#import_data"
  post "/delete_index", to: "elasticsearch#delete_index"

  post "/students/create", to: "students#create"
  get  "/students", to: "students#index"                
  get  "/students/:q", to: "students#search"         

  post "/students/run_allotment", to: "students#run_allotment"

  post "/departments/create", to: "departments#create"
  get  "/departments", to: "departments#index"           
  get  "/departments/:q", to: "departments#search"   

  get "/allotments", to: "allotments#index"


end