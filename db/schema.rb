# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_04_07_112858) do
  create_table "allotments", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "department_id", null: false
    t.integer "student_id", null: false
    t.datetime "updated_at", null: false
    t.index ["department_id"], name: "index_allotments_on_department_id"
    t.index ["student_id"], name: "index_allotments_on_student_id"
  end

  create_table "departments", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.integer "no_of_booked_seats"
    t.integer "total_seats"
    t.datetime "updated_at", null: false
  end

  create_table "students", force: :cascade do |t|
    t.boolean "allotted"
    t.datetime "created_at", null: false
    t.string "email"
    t.float "merit_score"
    t.string "name"
    t.json "preferences"
    t.string "status"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "allotments", "departments"
  add_foreign_key "allotments", "students"
end
