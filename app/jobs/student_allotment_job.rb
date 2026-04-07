class StudentAllotmentJob < ApplicationJob
  queue_as :default

  DEPARTMENT_CUTOFF = {
    1 => 80,  
    2 => 60,  
    3 => 40    
  }
  def perform(student_id)
    student = Student.find(student_id)
    return if student.allotted

    student.preferences.each do |dept_id|
      next if student.merit_score < DEPARTMENT_CUTOFF[dept_id]
      updated = Department.where(id: dept_id)
                          .where("no_of_booked_seats < total_seats")
                          .update_all("no_of_booked_seats = no_of_booked_seats + 1")

      if updated > 0
        Allotment.create!(student_id: student.id, department_id: dept_id)
        student.update!(status: "Allotted", allotted: true)
        return
      end
    end

    student.update!(status: "Not_Allotted", allotted: false)
  end
end
