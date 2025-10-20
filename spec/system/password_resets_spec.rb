require "rails_helper"

RSpec.describe "PasswordResets", type: :system do
  let!(:user) { FactoryBot.create(:user, email: "test@example.com") }

  before do
    allow(UserMailer).to receive_message_chain(:welcome_email, :deliver_now)
    ActionMailer::Base.deliveries.clear
  end

  it "sends password reset instructions via email" do
    visit new_user_password_path

    fill_in "Email", with: user.email
    click_button "Send me reset password instructions"


    reset_emails = ActionMailer::Base.deliveries.select do |mail|
      mail.subject.include?("Reset password instructions")
    end

    expect(reset_emails.size).to eq(1)
    expect(reset_emails.last.to).to include("test@example.com")
  end
end
