# frozen_string_literal: true

Given(/^there are events in the system$/) do
  # Create test data if needed
end

Given(/^I have filtered events by state$/) do
  select "California", from: "state"
  choose "State Only"
  find_button("Filter by State", disabled: :all).click
end

Given(/^I am viewing an event$/) do
  first_event = Event.first
  visit event_path(first_event)
end

Then(/^I should see "([^"]*)" as the page title$/) do |title|
  expect(page).to have_css('h1', text: title)
end

Then(/^I should see the events filter form$/) do
  expect(page).to have_css('form[action*="events"]')
  expect(page).to have_field('state')
  expect(page).to have_field('county')
end

Then(/^I should see the events table$/) do
  expect(page).to have_css('table#events')
end

Then(/^I should see the "([^"]*)" button$/) do |button_text|
  if button_text == "Add New Event" || button_text == "Reset Filters" || button_text == "Edit" || button_text == "View all articles"
    expect(page).to have_link(button_text)
  else
    expect(page).to have_button(button_text)
  end
end

Then(/^I should see the following table headers:$/) do |table|
  table.raw.flatten.each do |header|
    expect(page).to have_css('th', text: header)
  end
end

Then(/^each event row should have a "([^"]*)" button$/) do |button_text|
  expect(page).to have_css('tbody tr')
  page.all('tbody tr').each do |row|
    expect(row).to have_css('.btn-info', text: button_text)
  end
end

When(/^I choose "([^"]*)" filter$/) do |filter_type|
  if filter_type == "State Only"
    choose "actionmap-events-filter-state-radio"
  elsif filter_type == "County"
    choose "actionmap-events-filter-county-radio"
  end
end



When(/^I click "([^"]*)"$/) do |button_text|
  if button_text == "View all articles" || button_text == "Edit" || button_text == "Reset Filters" || button_text == "Add New Event"
    click_link(button_text)
  elsif button_text == "Filter by State"
    find_button(button_text, disabled: :all).click
  else
    click_button(button_text)
  end
end

Then(/^I should see events filtered by California$/) do
  expect(page).to have_content("California")
  page.all('tbody tr').each do |row|
    expect(row).to have_content("California")
  end
end

Then(/^I should see events filtered by Los Angeles County$/) do
  expect(page).to have_content("Los Angeles")
  page.all('tbody tr').each do |row|
    expect(row).to have_content("Los Angeles")
  end
end

Then(/^the URL should contain "([^"]*)"$/) do |param|
  expect(current_url).to include(param)
end

Then(/^I should see all events$/) do
  expect(page).to have_css('tbody tr')
end

Then(/^the filter form should be reset to defaults$/) do
  expect(page).to have_field('state', with: '')
  expect(page).to have_field('county', with: '')
  expect(page).to have_checked_field('actionmap-events-filter-state-radio')
  expect(page).to have_unchecked_field('actionmap-events-filter-county-radio')
end



When(/^I click "([^"]*)" for the first event$/) do |button_text|
  first('.btn-info').click
end

Then(/^I should see the event details$/) do
  expect(page).to have_css('h3', text: 'Event Details')
  expect(page).to have_css('.card-body')
end

Then(/^I should see the following event information:$/) do |table|
  table.raw.flatten.each do |field|
    expect(page).to have_content(field)
  end
end

Then(/^I should not see the events table$/) do
  expect(page).to have_content("There are no events that match the filters")
  expect(page).to have_css('table#events')
  expect(page).not_to have_css('tbody tr')
end

Then(/^the county dropdown should exist$/) do
  expect(page).to have_select('county')
end

Then(/^the "([^"]*)" button should exist$/) do |button_text|
  expect(page).to have_button(button_text)
end

When(/^I wait for county options to load$/) do
  # Just a placeholder for the step
end




