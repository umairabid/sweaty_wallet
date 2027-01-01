class TransactionRules::ApplyRule
  def initialize(rule, base_scope = nil)
    @rule = rule
    @arel_table = Transaction.arel_table
    @rules_scope = build_group_query(@rule.conditions)
    @category_scope = @arel_table.grouping(@arel_table[:category_id].eq(nil))
    @base_scope = base_scope || @rule.user.transactions
  end

  def preview_count
    preview.count
  end

  def preview
    @base_scope.where(@category_scope.and(@rules_scope))
  end

  def apply
    preview.update_all(category_id: @rule.category_id)
  end

  private

  def build_group_query(group)
    raise CustomerError, 'Group must have conditions' if group['conditions'].blank?

    combined = group['conditions'].reduce(nil) do |acc, condition|
      built = build_node(condition)
      join_conditions(acc, built, condition['join_by'])
    end
    @arel_table.grouping(combined)
  end

  def build_node(condition)
    return build_group_query(condition) if condition['type'] == 'group'

    build_condition(condition)
  end

  def join_conditions(existing, built, join_by)
    return built if join_by.blank?
    return existing.or(built) if join_by == 'or'
    return existing.and(built) if join_by == 'and'

    raise "Unsupported join type: #{join_by}"
  end

  def build_condition(condition)
    column = condition['type']
    value = condition['value']

    case column
    when 'tags'
      build_tags_condition(value)
    when 'transaction_type'
      @arel_table[:is_credit].eq(value == 'credit')
    else
      build_equality_condition(column, value)
    end
  end

  def build_equality_condition(column, value)
    arel_column = {
      'category_id' => :category_id,
      'bank_account_id' => :account_id,
      'amount' => :amount
    }[column]
    raise "Unsupported condition type: #{column}" unless arel_column

    @arel_table[arel_column].eq(value)
  end

  def build_tags_condition(value)
    tags = value.split(',').map(&:strip)
    conditions = tags.map { |tag| @arel_table[:description].matches("%#{tag}%", nil) }
    conditions.reduce { |acc, cond| acc.and(cond) }
  end
end
