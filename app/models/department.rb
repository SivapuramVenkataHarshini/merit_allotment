class Department < ApplicationRecord
    include Elasticsearch::Model
    include Elasticsearch::Model::Callbacks

    has_many :allotments

    def as_indexed_json(_options = {})
        {
        id: id,
        name: name,
        total_seats: total_seats,
        no_of_booked_seats: no_of_booked_seats
        }
    end
end
