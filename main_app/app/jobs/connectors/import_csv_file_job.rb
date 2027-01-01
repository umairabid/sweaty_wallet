class Connectors::ImportCsvFileJob < ApplicationJob
  queue_as :default

  include Broadcastable

  def perform(file_import)
    @channel_name = "file_import_#{file_import.id}"
    broadcast({ status: 'importing_transactions' })
    file_import.update!(status: 'processing')

    csv = CSV.parse(file_import.file.download, headers: true)
    connector = find_or_create_connector(file_import)
    import_account_transactions(connector, csv)

    file_import.update!(status: 'success')
    broadcast({ status: 'imported_transactions' })
  end

  attr_reader :channel_name

  private

  def find_or_create_connector(file_import)
    Connector.find_or_create_by!(user: file_import.user, bank: file_import.input['bank']) do |conn|
      conn.auth_type = 'transient'
      conn.status = 'connected'
    end
  end

  def import_account_transactions(connector, csv)
    csv.group_by { |row| row['external_account_id'] }.each do |account_id, transactions|
      account = find_or_create_account(connector, account_id, transactions)
      params = transactions.map { |t| t.to_h.symbolize_keys }
      Imports::ImportTransactions.call(account, params)
    end
  end

  def find_or_create_account(connector, account_id, transactions)
    connector.accounts.find_or_create_by!(external_id: account_id, is_active: true) do |acc|
      transaction = transactions.first
      acc.name = transaction['account_name']
      acc.account_type = transaction['account_type']
      acc.currency = transaction['currency']
    end
  end
end
