require 'rails_helper'

RSpec.describe "Projects", type: :system do
  before do
    driven_by(:rack_test)
  end

  scenario "user creates a new project" do
    user = FactoryBot.create(:user)
    sign_in user
    visit root_path

    expect {
      click_link "New Project"
      fill_in "Name", with: "Test Project"
      fill_in "Description", with: "Trying out Capybara"
      click_button "Create Project"
    }.to change(user.projects, :count).by(1)
  
    aggregate_failures do
      expect(page).to have_content "Project was successfully created"
      expect(page).to have_content "Test Project"
      expect(page).to have_content "Owner: #{user.name}"
    end
  end

  scenario "user completes a project" do
    # プロジェクトを持ったユーザーを準備する
    user = FactoryBot.create(:user)
    project = FactoryBot.create(:project, owner: user)
    # ユーザーはログインしている
    sign_in user
    # ユーザーがプロジェクト画⾯を開き、
    visit project_path(project)
    expect(page).to_not have_content "Completed"
    # "complete" ボタンをクリックすると、
    click_button "Complete"
    # プロジェクトは完了済みとしてマークされる
    expect(project.reload.completed?).to be true
    expect(page).to have_content "Congratulations, this project is complete!"
    expect(page).to have_content "Completed"
    expect(page).to_not have_button "Complete"
  end

  scenario "user cannot see completed projects" do
    user = FactoryBot.create(:user)
    completed_project = FactoryBot.create(:project, owner: user, completed: true)
    incomplete_project = FactoryBot.create(:project, owner: user, completed: false)
    sign_in user
    visit projects_path
    expect(page).to_not have_content completed_project.name
    expect(page).to have_content incomplete_project.name
  end
end
