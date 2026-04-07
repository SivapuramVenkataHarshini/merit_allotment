class MasterJob < ApplicationJob
  queue_as :default

  def perform
    students = Student.search(
      {
        query: {
          bool: {
            must: [
              { match: { status: "Selected" } },
              { match: { allotted: false } }
            ]
          }
        },
        sort: [{ merit_score: { order: "desc" } }]
      }
    ).records

    students.each do |student|
      StudentAllotmentJob.perform_later(student.id)
    end
  end
end
