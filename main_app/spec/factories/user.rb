FactoryBot.define do
  factory :user do
    name { 'John Doe' }
    email { 'user@email.com' }
    password { 'password123' }

    after(:build, &:skip_confirmation!)
  end
end
