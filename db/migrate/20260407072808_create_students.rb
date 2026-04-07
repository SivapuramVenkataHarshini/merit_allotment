class CreateStudents < ActiveRecord::Migration[8.1]
  def change
    create_table :students do |t|
      t.string :name
      t.string :email
      t.float :merit_score
      t.string :status
      t.boolean :allotted
      t.json :preferences

      t.timestamps
    end
  end
end
