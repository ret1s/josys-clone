require 'rails_helper'

RSpec.describe User, type: :model do
  before do
    organization = Organization.create!(name: 'Test Organization')
    User.create!(email: 'test@example.com', password: 'password', organization: organization)
  end

  describe 'validations' do
    it { should validate_presence_of(:email) }
    it { should validate_uniqueness_of(:email).case_insensitive }
    it { should validate_presence_of(:password) }
    it { should validate_length_of(:password).is_at_least(6) }
  end

  describe 'associations' do
    it { should have_many(:integrations).with_foreign_key(:provisioner_id).dependent(:destroy) }
    it { should have_one(:employee).dependent(:destroy) }
    it { should belong_to(:organization) }
  end
end
