require 'rails_helper'

RSpec.describe Project, type: :model do
  # it "does not allow duplicate project names per user" do
  #   user = FactoryBot.create(:user)
  #   FactoryBot.create(:project, owner: user, name: "Test Project")
  #   new_project = FactoryBot.build(:project, owner: user, name: "Test Project")

  #   new_project.valid?
  #   expect(new_project.errors[:name]).to include("has already been taken")
  # end

  # it "allows two users to share a project name" do
  #   user = FactoryBot.create(:user, first_name: "Joe")
  #   FactoryBot.create(:project, owner: user, name: "Test Project")

  #   other_user = FactoryBot.create(:user, first_name: "Jane")
  #   other_project = FactoryBot.build(:project, owner: other_user, name: "Test Project")

  #   expect(other_project).to be_valid
  # end

  it { is_expected.to validate_uniqueness_of(:name).scoped_to(:user_id) }

  describe "late status" do
    it "is late when the due date is past today" do
      project = FactoryBot.create(:project, :due_yesterday)
      expect(project).to be_late
    end

    it "is not late when the due date is today" do
      project = FactoryBot.create(:project, :due_today)
      expect(project).not_to be_late
    end

    it "is not late when the due date is in the future" do
      project = FactoryBot.create(:project, :due_tomorrow)
      expect(project).not_to be_late
    end

    it "can have many notes" do
      project = FactoryBot.create(:project, :with_notes)
      expect(project.notes.length).to eq 5
    end
  end
end
