class CreateAllotments < ActiveRecord::Migration[8.1]
  def change
    create_table :allotments do |t|
      t.references :student, null: false, foreign_key: true
      t.references :department, null: false, foreign_key: true

      t.timestamps
    end
  end
end
