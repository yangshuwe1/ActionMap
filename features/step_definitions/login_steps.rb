# frozen_string_literal: true

When(/^I visit the login page$/) do
    visit login_path
end

Then(/^I should see the login form$/) do
    expect(page).to have_css('form')
end

When(/^I visit the new event page directly$/) do
    visit new_my_event_path
end

Then(/^I should be redirected to login$/) do
    expect(current_path).to eq('/login')
end

When(/^I visit the user profile page$/) do
    visit user_profile_path
end

When(/^I visit the new news item page directly$/) do
    representative = Representative.first || Representative.create!(name: 'Test Representative')
    visit representative_new_my_news_item_path(representative)
end

When(/^I make an AJAX request for counties$/) do
    visit events_path
    select 'California', from: 'state'
end

Then(/^the counties action should be touched$/) do
    expect(page).to have_select('county')
end

When(/^I visit the search page$/) do
    visit search_representatives_path
end

Then(/^I should see the search form$/) do
    expect(page).to have_css('table')
    expect(page).to have_content('Table of Representatives')
end
