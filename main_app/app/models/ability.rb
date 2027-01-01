# frozen_string_literal: true

class Ability
  include CanCan::Ability

  def initialize(user)
    user ||= User.new # Guest user
    can :manage, :example_bank

    if user.id.nil?
      guest_abilities
      return
    end

    user_abilities
  end

  private

  def guest_abilities
    can :manage, :session
    can :manage, :registration
    can :manage, :password
    can :manage, :confirmation
    cannot :destroy, :session
  end

  def user_abilities
    can :manage, :dashboard
    can :manage, :account
    can :manage, :transaction
    can :manage, :category
    can :manage, :connector
    can :manage, :transaction_rule
    can :manage, :confirmation
    can :destroy, :session
    can :edit, :registration
    can :update, :registration
    can :manage, :financial_asset
    can :manage, :blocking_job
  end
end
