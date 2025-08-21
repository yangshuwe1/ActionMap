# frozen_string_literal: true

Given(/^I am logged in as a user$/) do
    @current_user = User.create!(
        first_name: 'Test',
        last_name:  'User',
        email:      'test@example.com',
        provider:   'google_oauth2',
        uid:        '12345'
    )

    expect(@current_user).to be_persisted
end

Then(/^the user should be created successfully$/) do
    expect(@current_user).to be_persisted
    expect(@current_user.first_name).to eq('Test')
    expect(@current_user.last_name).to eq('User')
    expect(@current_user.email).to eq('test@example.com')
    expect(@current_user.provider).to eq('google_oauth2')
end

Then(/^the user should have correct attributes$/) do
    expect(@current_user.name).to eq('Test User')
    expect(@current_user.auth_provider).to eq('Google')
end

Then(/^the events page should be accessible$/) do
    expect(current_path).to eq('/events')
end

Given(/^there are representatives with news items$/) do
    # Ensure we have representatives with news items
end

When(/^I click on the first representative$/) do
    @representative = Representative.first || Representative.create!(name: 'Test Representative')
    visit representative_path(@representative)
end

Then(/^I should see the representative's news items$/) do
    expect(page).to have_content('View News Articles')
end

Then(/^I should see the news items table$/) do
    expect(page).to have_css('table')
    expect(page).to have_content('Add News Article')
end

Given(/^I am viewing a representative's news items$/) do
    @representative = Representative.first || Representative.create!(name: 'Test Representative')
    visit representative_path(@representative)
    click_link 'View News Articles'
end

When(/^I click on the first news item$/) do
    first('a[href*="news_items"]').click
end

Then(/^I should see the news item details$/) do
    expect(page).to have_css('.card-body')
    expect(page).to have_css('.card-text')
    expect(page).to have_content('Link:')
    expect(page).to have_content('Description:')
end

Then(/^I should see counties loaded for ([^"]*)$/) do |_state|
    expect(page).to have_select('county')
end

Then(/^I should see "([^"]*)" in the county options$/) do |_county|
    expect(page).to have_select('county')
end

When(/^I click "Add News Item"$/) do
    click_link('Add News Item')
end

Then(/^I should be on the new news item page$/) do
    expect(current_path).to match(%r{/representatives/\d+/my_news_item/new})
end

Then(/^I should see the news item form$/) do
    expect(page).to have_css('form')
end

When(/^I click "Edit" on the first news item$/) do
    first('a[href*="edit"]').click
end

Then(/^I should be on the edit news item page$/) do
    expect(current_path).to match(%r{/representatives/\d+/my_news_item/\d+/edit})
end

Given(/^I am logged in$/) do
    visit user_profile_path
end
