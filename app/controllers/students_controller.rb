class StudentsController < ApplicationController
    skip_before_action :verify_authenticity_token

    def create
        dept_ids = convert_preferences_to_ids(params[:student][:preferences])

        cutoff = 39

        departments = Department.where(id: dept_ids)

        has_seat = departments.any? do |dept|
            dept.no_of_booked_seats < dept.total_seats
        end

        status =
            if params[:student][:merit_score].to_i >= cutoff && has_seat
                "Selected"
            else
                "Rejected"
            end
        student = Student.create!(
            name: params[:student][:name],
            email: params[:student][:email],
            merit_score: params[:student][:merit_score],
            preferences: dept_ids,
            status: status,
            allotted: false
        )

        render json: student
    end
    def index
        students = Student.search("*").results.map(&:_source)
        render json: students
    end

    def run_allotment
        MasterJob.perform_later
        render json: { message: "Allotment started" }
    end
    def search
        students = Student.search(
            query: {
            multi_match: {
                query: params[:q],
                fields: ["name", "email"]
            }
            }
        ).results.map(&:_source)

        render json: students
    end
    private

    def convert_preferences_to_ids(pref_names)
        departments = Department.where("LOWER(name) IN (?)", pref_names.map(&:downcase))

        if departments.size != pref_names.size
            raise "Invalid department name"
        end

        pref_names.map do |name|
            departments.find { |d| d.name.downcase == name.downcase }&.id
        end
    end
end