# frozen_string_literal: true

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

ActiveRecord::Schema[7.1].define(version: 20_250_913_102_407) do
  # These are extensions that must be enabled in order to support this database
  enable_extension 'plpgsql'

  create_table 'active_storage_attachments', force: :cascade do |t|
    t.string 'name', null: false
    t.string 'record_type', null: false
    t.bigint 'record_id', null: false
    t.bigint 'blob_id', null: false
    t.datetime 'created_at', null: false
    t.index ['blob_id'], name: 'index_active_storage_attachments_on_blob_id'
    t.index %w[record_type record_id name blob_id], name: 'index_active_storage_attachments_uniqueness',
                                                    unique: true
  end

  create_table 'active_storage_blobs', force: :cascade do |t|
    t.string 'key', null: false
    t.string 'filename', null: false
    t.string 'content_type'
    t.text 'metadata'
    t.string 'service_name', null: false
    t.bigint 'byte_size', null: false
    t.string 'checksum'
    t.datetime 'created_at', null: false
    t.index ['key'], name: 'index_active_storage_blobs_on_key', unique: true
  end

  create_table 'active_storage_variant_records', force: :cascade do |t|
    t.bigint 'blob_id', null: false
    t.string 'variation_digest', null: false
    t.index %w[blob_id variation_digest], name: 'index_active_storage_variant_records_uniqueness', unique: true
  end

  create_table 'brands', force: :cascade do |t|
    t.string 'name', null: false
    t.datetime 'deleted_at'
    t.datetime 'created_at', null: false
    t.datetime 'updated_at', null: false
  end

  create_table 'categories', force: :cascade do |t|
    t.string 'name', null: false
    t.datetime 'deleted_at'
    t.datetime 'created_at', null: false
    t.datetime 'updated_at', null: false
  end

  create_table 'items', force: :cascade do |t|
    t.bigint 'category_id', null: false
    t.bigint 'brand_id', null: false
    t.string 'name', null: false
    t.integer 'sale_type', default: 0
    t.text 'description'
    t.integer 'available_stock', default: 0
    t.decimal 'unit_price', precision: 10, scale: 2, default: '0.0'
    t.string 'price_unit', default: 'kg'
    t.datetime 'created_at', null: false
    t.datetime 'updated_at', null: false
    t.index ['brand_id'], name: 'index_items_on_brand_id'
    t.index ['category_id'], name: 'index_items_on_category_id'
  end

  create_table 'promotion_manager_promotions', force: :cascade do |t|
    t.string 'promotable_type', null: false
    t.bigint 'promotable_id', null: false
    t.string 'type', null: false
    t.datetime 'start_time', null: false
    t.datetime 'end_time'
    t.decimal 'flat_fee_amount', precision: 10, scale: 2
    t.decimal 'percentage_amount', precision: 5, scale: 2
    t.integer 'buy_quantity'
    t.integer 'get_quantity'
    t.decimal 'get_discount_percentage', precision: 5, scale: 2
    t.decimal 'weight_threshold', precision: 10, scale: 2
    t.decimal 'weight_discount_percentage', precision: 5, scale: 2
    t.datetime 'created_at', null: false
    t.datetime 'updated_at', null: false
    t.index %w[promotable_type promotable_id], name: 'idx_on_promotable_type_promotable_id_6fbae91c38'
    t.index %w[promotable_type promotable_id], name: 'index_promotion_manager_promotions_on_promotable'
  end

  add_foreign_key 'active_storage_attachments', 'active_storage_blobs', column: 'blob_id'
  add_foreign_key 'active_storage_variant_records', 'active_storage_blobs', column: 'blob_id'
end
