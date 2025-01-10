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

ActiveRecord::Schema[8.0].define(version: 2025_01_10_041413) do
  create_table "app_catalogs", force: :cascade do |t|
    t.string "name", null: false
    t.string "integration_type", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "devices", force: :cascade do |t|
    t.string "assetNumber", null: false
    t.string "deviceStatus", null: false
    t.string "deviceType"
    t.string "manufacturer"
    t.string "modelNumber"
    t.string "modelName"
    t.string "operatingSystem"
    t.string "assignee"
    t.date "assignedDate"
    t.integer "user_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_devices_on_user_id"
  end

  create_table "integrations", force: :cascade do |t|
    t.string "label", null: false
    t.integer "app_catalog_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["app_catalog_id"], name: "index_integrations_on_app_catalog_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "name"
    t.string "email", null: false
    t.string "department"
    t.string "title"
    t.string "userCategory"
    t.string "status"
    t.string "devices"
    t.date "startDate"
    t.date "endDate"
    t.string "workLocation"
    t.text "additionalInfo"
    t.string "role"
    t.string "password_digest"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.index ["email"], name: "index_users_on_email", unique: true
  end

  add_foreign_key "devices", "users"
  add_foreign_key "integrations", "app_catalogs"
end
