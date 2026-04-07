class AllotmentsController < ApplicationController
  def index
    allotments = Allotment.includes(:student, :department)

    result = allotments.map do |a|
      {
        student_name: a.student.name,
        department_name: a.department.name
      }
    end

    render json: result
  end
end