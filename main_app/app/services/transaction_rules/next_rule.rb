class TransactionRules::NextRule
  include Callable

  def initialize(transaction_rule)
    @transaction_rule = transaction_rule
    @user = transaction_rule.user
  end

  def call
    rules = ordered_rules
    current_index = rules.find_index { |rule| rule.id == @transaction_rule.id }
    candidate_rules(rules, current_index).find do |rule|
      TransactionRules::ApplyRule.new(rule).preview_count.positive?
    end
  end

  private

  def ordered_rules
    @user.transaction_rules.order(name: :asc, id: :asc).to_a
  end

  def candidate_rules(rules, current_index)
    rules.rotate(current_index + 1)[0...-1]
  end
end
