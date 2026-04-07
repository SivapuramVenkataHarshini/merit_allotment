class CreateDepartments < ActiveRecord::Migration[8.1]
  def change
    create_table :departments do |t|
      t.string :name
      t.integer :total_seats
      t.integer :current_seats

      t.timestamps
    end
  end
end
