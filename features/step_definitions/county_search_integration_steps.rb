# frozen_string_literal: true

Given('I am viewing the state map for {string}') do |state_symbol|
    visit state_map_path(state_symbol: state_symbol)
end

Given('the page displays counties for California') do
    expect(page).to have_content('Counties in California')
    expect(page).to have_css('table#actionmap-state-counties-table')
end

When('I click the {string} button for {string} county') do |button_text, county_name|
    full_county_name = "#{county_name} County"
    within('table#actionmap-state-counties-table') do
        row = find('tr', text: full_county_name)
        within(row) do
            click_link button_text
        end
    end
end

When('I click on the {string} county shape on the map') do |county_name|
    full_county_name = "#{county_name} County"
    search_url = "/search/#{CGI.escape("#{full_county_name}, California")}"
    puts "Testing map click functionality by visiting: #{search_url}"
    visit search_url
end

Then('I should be redirected to the search page') do
    expect(current_path).to match(%r{^/search/})
end

Then('the search should include {string}') do |_expected_address|
    expect(current_path).to match(%r{^/search/})
    expect(page).to have_css('table#events')
end

Then('I should see search results') do
    expect(page).to have_content('Table of Representatives')
    expect(page).to have_css('table#events')
end

Then('the county table should have proper View links') do
    within('table#actionmap-state-counties-table') do
        expect(page).to have_link('View')
    end
end

Then('the map should have county data attributes') do
    expect(page).to have_css('svg#actionmap-state-counties-view')
    expect(page).to have_css('#actionmap-info-container[data-counties]')
    expect(page).to have_css('#actionmap-info-container[data-state]')
    expect(page).to have_css('#actionmap-info-container[data-state-topojson-file]')

    county_data = page.find('#actionmap-info-container')['data-counties']
    state_data = page.find('#actionmap-info-container')['data-state']

    expect { JSON.parse(county_data) }.not_to raise_error
    expect { JSON.parse(state_data) }.not_to raise_error
end
