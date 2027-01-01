class Imports::ImportTransactions
  include Callable

  def initialize(account, t_params)
    @account = account
    @t_params = t_params
  end

  def call
    persist!
  end

  def persist!
    @account.transactions.create!(new_transaction_params)
  end

  def new_transaction_params
    @t_params
      .reject { |t| existing_transaction?(t) }
      .map { |t| build_transaction_params(t) }
  end

  def existing_transaction?(transaction)
    return true if existing_transactions_by_external_id[transaction[:external_id]].present?

    secondary_id = transaction[:secondary_external_id]
    secondary_id.present? &&
      existing_transactions_by_secondary_external_id[secondary_id.present?]
  end

  def build_transaction_params(transaction)
    amount = parse_amount(transaction[:amount])
    is_credit = transaction[:is_credit]
    is_credit = transaction[:type].downcase == 'credit' if is_credit.nil?

    {
      external_id: transaction[:external_id],
      secondary_external_id: transaction[:secondary_external_id],
      description: transaction[:description],
      date: transaction[:date],
      is_credit:,
      amount: amount.negative? ? amount.abs : amount,
      external_object: transaction[:external_object]
    }
  end

  def parse_amount(amount)
    amount.instance_of?(String) ? amount.tr(',', '').to_d : amount
  end

  def existing_transactions_by_external_id
    @existing_transactions_by_external_id ||= begin
      external_ids = @t_params.map { |t| t[:external_id] }
      @account.transactions.unscoped.where(external_id: external_ids)
        .to_h { |t| [t.external_id, t.id] }
    end
  end

  def existing_transactions_by_secondary_external_id
    @existing_transactions_by_secondary_external_id ||= begin
      secondary_external_ids = @t_params.map { |t| t[:secondary_external_id] }.compact!
      @account.transactions.unscoped.where(secondary_external_id: secondary_external_ids)
        .to_h { |t| [t.secondary_external_id, t.id] }
    end
  end
end
