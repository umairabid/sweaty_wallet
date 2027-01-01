require 'rails_helper'

RSpec.describe TransactionRules::NextRule do
  let(:user) { create(:user) }
  let(:category1) { create(:category, user: user, name: 'Category 1') }
  let!(:rule1) { create(:transaction_rule, user: user, category: category1, name: 'a') }
  let!(:rule2) { create(:transaction_rule, user: user, category: category1, name: 'b') }
  let!(:rule3) { create(:transaction_rule, user: user, category: category1, name: 'b') }
  let!(:rule4) { create(:transaction_rule, user: user, category: category1, name: 'c') }
  let!(:rule5) { create(:transaction_rule, user: user, category: category1, name: 'd') }

  context 'when rule has same name' do
    before do
      allow(TransactionRules::ApplyRule).to receive(:new) do |_rule|
        double(preview_count: 1)
      end
    end
    it 'returns next rule' do
      expect(TransactionRules::NextRule.call(rule2)).to eq(rule3)
    end
  end

  context 'when next rule does not have transactions' do
    before do
      allow(TransactionRules::ApplyRule).to receive(:new) do |rule|
        if rule.name == 'b'
          double(preview_count: 0)
        else
          double(preview_count: 1)
        end
      end
    end
    it 'returns next rule' do
      expect(TransactionRules::NextRule.call(rule2)).to eq(rule4)
    end
  end
end
