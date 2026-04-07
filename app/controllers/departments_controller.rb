class DepartmentsController < ApplicationController
    skip_before_action :verify_authenticity_token

    def create
        dept = Department.create!(department_params)
        render json: dept
    end
    def index
        departments = Department.search("*").results.map(&:_source)
        render json: departments
    end
    def search
        departments = Department.search(
            query: {
                match: {
                    name: params[:q]
                }
            }
        ).results.map(&:_source)

        render json: departments
    end
    private

    def department_params
        params.require(:department).permit(:name, :total_seats, :no_of_booked_seats)
    end

end