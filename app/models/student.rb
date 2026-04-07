class Student < ApplicationRecord
    include Elasticsearch::Model
    include Elasticsearch::Model::Callbacks

    has_one :allotment

    def as_indexed_json(options={})
        {
        name: name,
        email: email,
        merit_score: merit_score,
        status: status,
        allotted: allotted,
        preferences: preferences
        }
    end
end
