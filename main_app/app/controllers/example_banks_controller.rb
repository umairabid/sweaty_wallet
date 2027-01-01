class ExampleBanksController < ApplicationController
  skip_before_action :authenticate_user!
  skip_before_action :verify_authenticity_token
  before_action :set_transactions, only: [:show]

  layout 'slim'

  def index
    render :accounts
  end

  def show
    if params[:id] == 'credit'
      render :credit_transactions
    elsif params[:id] == 'debit'
      render :debit_transactions
    end
  end

  private

  def set_transactions
    is_credit = params[:id] == 'credit'
    transactions = rand(15..20).times.map { |i| build_transaction(i, is_credit) }
    @transactions = transactions.sort_by { |t| Date.parse(t[:date]) }.reverse
  end

  def build_transaction(index, is_credit)
    is_transaction_credit = is_credit ? (index % 4 != 0) : (index % 5).zero?
    {
      date: sample_dates.sample.strftime('%b %d, %Y'),
      description: transaction_descriptions(is_credit).sample,
      amount: format('%.2f', rand(5.0..500.0)),
      type: is_transaction_credit ? 'credit' : 'debit'
    }
  end

  def sample_dates
    @sample_dates ||= ((Date.today - 1.month)..Date.today).to_a
  end

  def transaction_descriptions(is_credit)
    is_credit ? credit_descriptions : debit_descriptions
  end

  def credit_descriptions
    [
      'Amazon.ca', 'Grocery Store', 'Coffee Shop', 'Gas Station', 'Restaurant',
      'Online Shopping', 'Pharmacy', 'Payment Thank You', 'Department Store',
      'Fast Food', 'Uber Trip', 'Netflix', 'Spotify', 'Gym Membership'
    ]
  end

  def debit_descriptions
    [
      'Payroll Deposit', 'Rent Payment', 'Utilities', 'ATM Withdrawal',
      'Grocery Store', 'Restaurant', 'Coffee Shop', 'Gas Station',
      'E-Transfer', 'Insurance Payment', 'Phone Bill', 'Internet Bill',
      'Deposit Interest', 'Refund', 'Bank Transfer'
    ]
  end
end
