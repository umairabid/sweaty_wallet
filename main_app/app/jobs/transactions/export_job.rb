class Transactions::ExportJob < ApplicationJob
  include Broadcastable
  include Rails.application.routes.url_helpers

  queue_as :default

  def perform(user, filters: {})
    filter_model = Transactions::Model.new(user, filters || {})
    scope = Transactions::ScopeBuilder.call(filter_model, user.transactions)
    file = Transactions::Export.call(scope, channel_name)
    if file.nil?
      broadcast({ status: 'success', html: 'No records were found to export' })
      return
    end

    attach_export(user, file)
    broadcast_success(user)
  end

  def channel_name
    "background_process_#{job_id}"
  end

  private

  def attach_export(user, file)
    user.transaction_exports.attach({
      io: File.open(file.path),
      content_type: 'text/csv',
      filename: File.basename(file.path),
      identify: true
    })
    user.save!
  end

  def broadcast_success(user)
    url = rails_blob_path(user.transaction_exports.last, only_path: true)
    html = ApplicationController.render(
      partial: 'helpers/background_success_messages/export_transactions',
      locals: { url: url }
    )
    broadcast({ status: 'success', html: html })
  end
end
