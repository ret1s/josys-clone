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

ActiveRecord::Schema[8.0].define(version: 2025_02_24_074349) do
  create_table "apps", force: :cascade do |t|
    t.string "name", null: false
    t.string "integration_type", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "integration_users", force: :cascade do |t|
    t.json "integration_info"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "integration_id"
    t.integer "matching_user_id"
    t.index ["integration_id"], name: "index_integration_users_on_integration_id"
    t.index ["matching_user_id"], name: "index_integration_users_on_matching_user_id"
  end

  create_table "integrations", force: :cascade do |t|
    t.string "label", null: false
    t.integer "app_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.datetime "last_refresh_at"
    t.json "credentials"
    t.integer "provisioner_id", null: false
    t.string "workspace_id"
    t.index ["app_id", "provisioner_id", "workspace_id"], name: "index_integrations_on_app_provisioner_workspace", unique: true
    t.index ["app_id"], name: "index_integrations_on_app_id"
    t.index ["provisioner_id"], name: "index_integrations_on_provisioner_id"
  end

  create_table "organizations", force: :cascade do |t|
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "users", force: :cascade do |t|
    t.string "email", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.integer "organization_id", null: false
    t.boolean "is_admin", default: false, null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["organization_id"], name: "index_users_on_organization_id"
  end

  add_foreign_key "integration_users", "integrations"
  add_foreign_key "integration_users", "users", column: "matching_user_id"
  add_foreign_key "integrations", "apps"
  add_foreign_key "integrations", "users", column: "provisioner_id"
  add_foreign_key "users", "organizations"
end
