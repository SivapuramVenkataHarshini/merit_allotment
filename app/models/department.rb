class Department < ApplicationRecord
    include Elasticsearch::Model
    include Elasticsearch::Model::Callbacks

    has_many :allotments

    def as_indexed_json(_options = {})
        {
        id: id,
        name: name,
        total_seats: total_seats,
        current_seats: current_seats
        }
    end
end
