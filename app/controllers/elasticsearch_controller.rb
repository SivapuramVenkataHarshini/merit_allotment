class ElasticsearchController < ApplicationController
  skip_before_action :verify_authenticity_token

  def create_index
    unless Student.__elasticsearch__.index_exists?
      Student.__elasticsearch__.create_index!(
        settings: {
          index: {
            number_of_shards: 3,       
            number_of_replicas: 1      
          }
        },
        mappings: {
          properties: {
            name: { type: "text" },
            email: { type: "keyword" },
            merit_score: { type: "float" },
            status: { type: "keyword" },
            allotted: { type: "boolean" },
            preferences: { type: "integer" } 
          }
        }
      )
    end

    unless Department.__elasticsearch__.index_exists?
      Department.__elasticsearch__.create_index!(
        settings: {
          index: {
            number_of_shards: 2,
            number_of_replicas: 1
          }
        },
        mappings: {
          properties: {
            name: { type: "keyword" },
            total_seats: { type: "integer" },
            no_of_booked_seats: { type: "integer" }
          }
        }
      )
    end

    render json: { message: "Indexes created successfully" }
  end

  def import_data
    Student.import(force: true) 
    Department.import(force: true)

    render json: { message: "Data imported successfully" }
  end
end