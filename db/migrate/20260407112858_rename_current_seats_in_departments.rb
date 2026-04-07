class RenameCurrentSeatsInDepartments < ActiveRecord::Migration[8.1]
  def change
    rename_column :departments, :current_seats, :no_of_booked_seats
  end
end