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

ActiveRecord::Schema[8.1].define(version: 20_250_817_160_816) do
  # These are extensions that must be enabled in order to support this database
  enable_extension 'pg_catalog.plpgsql'
  enable_extension 'vector'

  create_table 'accounts', force: :cascade do |t|
    t.integer 'account_type', null: false
    t.decimal 'balance', default: '0.0', null: false
    t.bigint 'connector_id', null: false
    t.datetime 'created_at', null: false
    t.string 'currency', null: false
    t.datetime 'deleted_at'
    t.string 'external_id', null: false
    t.boolean 'is_active', default: false, null: false
    t.string 'name', null: false
    t.string 'nick_name'
    t.datetime 'updated_at', null: false
    t.index %w[connector_id deleted_at], name: 'index_accounts_on_connector_id_and_deleted_at'
    t.index %w[connector_id external_id],
      name: 'index_accounts_on_connector_id_and_external_id', unique: true
    t.index %w[connector_id is_active], name: 'index_accounts_on_connector_id_and_is_active'
    t.index ['connector_id'], name: 'index_accounts_on_connector_id'
  end

  create_table 'active_storage_attachments', force: :cascade do |t|
    t.bigint 'blob_id', null: false
    t.datetime 'created_at', null: false
    t.string 'name', null: false
    t.bigint 'record_id', null: false
    t.string 'record_type', null: false
    t.index ['blob_id'], name: 'index_active_storage_attachments_on_blob_id'
    t.index %w[record_type record_id name blob_id],
      name: 'index_active_storage_attachments_uniqueness', unique: true
  end

  create_table 'active_storage_blobs', force: :cascade do |t|
    t.bigint 'byte_size', null: false
    t.string 'checksum'
    t.string 'content_type'
    t.datetime 'created_at', null: false
    t.string 'filename', null: false
    t.string 'key', null: false
    t.text 'metadata'
    t.string 'service_name', null: false
    t.index ['key'], name: 'index_active_storage_blobs_on_key', unique: true
  end

  create_table 'active_storage_variant_records', force: :cascade do |t|
    t.bigint 'blob_id', null: false
    t.string 'variation_digest', null: false
    t.index %w[blob_id variation_digest],
      name: 'index_active_storage_variant_records_uniqueness', unique: true
  end

  create_table 'assets', force: :cascade do |t|
    t.integer 'asset_type', default: 0, null: false
    t.datetime 'created_at', null: false
    t.text 'description'
    t.string 'name', null: false
    t.datetime 'updated_at', null: false
    t.bigint 'user_id', null: false
    t.decimal 'value', null: false
    t.index ['user_id'], name: 'index_assets_on_user_id'
  end

  create_table 'categories', force: :cascade do |t|
    t.string 'code', null: false
    t.datetime 'created_at', null: false
    t.string 'name', null: false
    t.integer 'parent_category_id'
    t.datetime 'updated_at', null: false
    t.bigint 'user_id', null: false
    t.index ['parent_category_id'], name: 'index_categories_on_parent_category_id'
    t.index ['user_id'], name: 'index_categories_on_user_id'
  end

  create_table 'connectors', force: :cascade do |t|
    t.integer 'auth_method', default: 1, null: false
    t.integer 'auth_type', null: false
    t.integer 'bank', null: false
    t.datetime 'created_at', null: false
    t.string 'password'
    t.integer 'status', default: 1, null: false
    t.string 'two_factor_key'
    t.datetime 'updated_at', null: false
    t.bigint 'user_id', null: false
    t.string 'username'
    t.index ['auth_type'], name: 'index_connectors_on_auth_type'
    t.index ['bank'], name: 'index_connectors_on_bank'
    t.index ['status'], name: 'index_connectors_on_status'
    t.index ['user_id'], name: 'index_connectors_on_user_id'
  end

  create_table 'file_imports', force: :cascade do |t|
    t.datetime 'created_at', null: false
    t.jsonb 'input', default: {}
    t.jsonb 'output', default: {}
    t.integer 'status', default: 1, null: false
    t.datetime 'updated_at', null: false
    t.bigint 'user_id', null: false
    t.index ['user_id'], name: 'index_file_imports_on_user_id'
  end

  create_table 'good_job_batches', id: :uuid, default: lambda {
    'gen_random_uuid()'
  }, force: :cascade do |t|
    t.integer 'callback_priority'
    t.text 'callback_queue_name'
    t.datetime 'created_at', null: false
    t.text 'description'
    t.datetime 'discarded_at'
    t.datetime 'enqueued_at'
    t.datetime 'finished_at'
    t.text 'on_discard'
    t.text 'on_finish'
    t.text 'on_success'
    t.jsonb 'serialized_properties'
    t.datetime 'updated_at', null: false
  end

  create_table 'good_job_executions', id: :uuid, default: lambda {
    'gen_random_uuid()'
  }, force: :cascade do |t|
    t.uuid 'active_job_id', null: false
    t.datetime 'created_at', null: false
    t.text 'error'
    t.text 'error_backtrace', array: true
    t.integer 'error_event', limit: 2
    t.datetime 'finished_at'
    t.text 'job_class'
    t.uuid 'process_id'
    t.text 'queue_name'
    t.datetime 'scheduled_at'
    t.jsonb 'serialized_params'
    t.datetime 'updated_at', null: false
    t.index %w[active_job_id created_at],
      name: 'index_good_job_executions_on_active_job_id_and_created_at'
    t.index %w[process_id created_at],
      name: 'index_good_job_executions_on_process_id_and_created_at'
  end

  create_table 'good_job_processes', id: :uuid, default: lambda {
    'gen_random_uuid()'
  }, force: :cascade do |t|
    t.datetime 'created_at', null: false
    t.integer 'lock_type', limit: 2
    t.jsonb 'state'
    t.datetime 'updated_at', null: false
  end

  create_table 'good_job_settings', id: :uuid, default: lambda {
    'gen_random_uuid()'
  }, force: :cascade do |t|
    t.datetime 'created_at', null: false
    t.text 'key'
    t.datetime 'updated_at', null: false
    t.jsonb 'value'
    t.index ['key'], name: 'index_good_job_settings_on_key', unique: true
  end

  create_table 'good_jobs', id: :uuid, default: -> { 'gen_random_uuid()' }, force: :cascade do |t|
    t.uuid 'active_job_id'
    t.uuid 'batch_callback_id'
    t.uuid 'batch_id'
    t.text 'concurrency_key'
    t.datetime 'created_at', null: false
    t.datetime 'cron_at'
    t.text 'cron_key'
    t.text 'error'
    t.integer 'error_event', limit: 2
    t.integer 'executions_count'
    t.datetime 'finished_at'
    t.boolean 'is_discrete'
    t.text 'job_class'
    t.text 'labels', array: true
    t.datetime 'locked_at'
    t.uuid 'locked_by_id'
    t.datetime 'performed_at'
    t.integer 'priority'
    t.text 'queue_name'
    t.uuid 'retried_good_job_id'
    t.datetime 'scheduled_at'
    t.jsonb 'serialized_params'
    t.datetime 'updated_at', null: false
    t.index %w[active_job_id created_at],
      name: 'index_good_jobs_on_active_job_id_and_created_at'
    t.index ['batch_callback_id'], name: 'index_good_jobs_on_batch_callback_id',
      where: '(batch_callback_id IS NOT NULL)'
    t.index ['batch_id'], name: 'index_good_jobs_on_batch_id', where: '(batch_id IS NOT NULL)'
    t.index ['concurrency_key'], name: 'index_good_jobs_on_concurrency_key_when_unfinished',
      where: '(finished_at IS NULL)'
    t.index %w[cron_key created_at], name: 'index_good_jobs_on_cron_key_and_created_at_cond',
      where: '(cron_key IS NOT NULL)'
    t.index %w[cron_key cron_at], name: 'index_good_jobs_on_cron_key_and_cron_at_cond',
      unique: true, where: '(cron_key IS NOT NULL)'
    t.index ['finished_at'], name: 'index_good_jobs_jobs_on_finished_at',
      where: '((retried_good_job_id IS NULL) AND (finished_at IS NOT NULL))'
    t.index ['labels'], name: 'index_good_jobs_on_labels', where: '(labels IS NOT NULL)',
      using: :gin
    t.index ['locked_by_id'], name: 'index_good_jobs_on_locked_by_id',
      where: '(locked_by_id IS NOT NULL)'
    t.index %w[priority created_at], name: 'index_good_job_jobs_for_candidate_lookup',
      where: '(finished_at IS NULL)'
    t.index %w[priority created_at],
      name: 'index_good_jobs_jobs_on_priority_created_at_when_unfinished', order: { priority: 'DESC NULLS LAST' }, where: '(finished_at IS NULL)'
    t.index %w[priority scheduled_at],
      name: 'index_good_jobs_on_priority_scheduled_at_unfinished_unlocked', where: '((finished_at IS NULL) AND (locked_by_id IS NULL))'
    t.index %w[queue_name scheduled_at],
      name: 'index_good_jobs_on_queue_name_and_scheduled_at', where: '(finished_at IS NULL)'
    t.index ['scheduled_at'], name: 'index_good_jobs_on_scheduled_at',
      where: '(finished_at IS NULL)'
  end

  create_table 'transaction_neighbors', force: :cascade do |t|
    t.datetime 'created_at', null: false
    t.bigint 'neighbor_id', null: false
    t.bigint 'transaction_id', null: false
    t.datetime 'updated_at', null: false
    t.index ['neighbor_id'], name: 'index_transaction_neighbors_on_neighbor_id'
    t.index ['transaction_id'], name: 'index_transaction_neighbors_on_transaction_id'
  end

  create_table 'transaction_rules', force: :cascade do |t|
    t.bigint 'category_id', null: false
    t.jsonb 'conditions'
    t.datetime 'created_at', null: false
    t.string 'name', null: false
    t.datetime 'updated_at', null: false
    t.bigint 'user_id', null: false
    t.index ['category_id'], name: 'index_transaction_rules_on_category_id'
    t.index ['user_id'], name: 'index_transaction_rules_on_user_id'
  end

  create_table 'transactions', force: :cascade do |t|
    t.bigint 'account_id', null: false
    t.decimal 'amount', default: '0.0', null: false
    t.bigint 'category_id'
    t.datetime 'created_at', null: false
    t.date 'date', null: false
    t.datetime 'deleted_at'
    t.string 'description', null: false
    t.vector 'embedding', limit: 768
    t.string 'external_id', null: false
    t.jsonb 'external_object', default: {}
    t.boolean 'is_credit', default: false, null: false
    t.string 'secondary_external_id'
    t.bigint 'suggested_category_id'
    t.datetime 'updated_at', null: false
    t.index ['account_id'], name: 'index_transactions_on_account_id'
    t.index ['category_id'], name: 'index_transactions_on_category_id'
    t.index ['secondary_external_id'], name: 'index_transactions_on_secondary_external_id'
    t.index ['suggested_category_id'], name: 'index_transactions_on_suggested_category_id'
  end

  create_table 'users', force: :cascade do |t|
    t.datetime 'confirmation_sent_at'
    t.string 'confirmation_token'
    t.datetime 'confirmed_at'
    t.datetime 'created_at', null: false
    t.datetime 'current_sign_in_at'
    t.string 'current_sign_in_ip'
    t.string 'email', default: '', null: false
    t.string 'encrypted_password', default: '', null: false
    t.datetime 'last_sign_in_at'
    t.string 'last_sign_in_ip'
    t.string 'name', null: false
    t.datetime 'remember_created_at'
    t.datetime 'reset_password_sent_at'
    t.string 'reset_password_token'
    t.integer 'sign_in_count', default: 0, null: false
    t.string 'unconfirmed_email'
    t.datetime 'updated_at', null: false
    t.index ['confirmation_token'], name: 'index_users_on_confirmation_token', unique: true
    t.index ['email'], name: 'index_users_on_email', unique: true
    t.index ['reset_password_token'], name: 'index_users_on_reset_password_token', unique: true
  end

  add_foreign_key 'accounts', 'connectors', on_delete: :cascade
  add_foreign_key 'active_storage_attachments', 'active_storage_blobs', column: 'blob_id'
  add_foreign_key 'active_storage_variant_records', 'active_storage_blobs', column: 'blob_id'
  add_foreign_key 'assets', 'users'
  add_foreign_key 'categories', 'users'
  add_foreign_key 'connectors', 'users', on_delete: :cascade
  add_foreign_key 'file_imports', 'users'
  add_foreign_key 'transaction_neighbors', 'transactions', column: 'neighbor_id'
  add_foreign_key 'transaction_rules', 'categories'
  add_foreign_key 'transaction_rules', 'users'
  add_foreign_key 'transactions', 'accounts', on_delete: :cascade
  add_foreign_key 'transactions', 'categories', column: 'suggested_category_id'
  add_foreign_key 'transactions', 'categories', on_delete: :nullify
end
