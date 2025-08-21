# frozen_string_literal: true

module NavigationHelpers
    def url_helpers
        Rails.application.routes.url_helpers
    end

    def path_to(page_name)
        specific_path = get_specific_path(page_name)
        return specific_path if specific_path

        generic_path = get_generic_path(page_name)
        return generic_path if generic_path

        raise %(Can't find mapping from "#{page_name}" to a path. Add it in #{__FILE__}.)
    end

    private

    def get_specific_path(page_name)
        basic_paths(page_name) ||
            event_paths(page_name) ||
            news_item_paths(page_name) ||
            map_paths(page_name)
    end

    def basic_paths(page_name)
        case page_name
        when /the home\s?page/i
            url_helpers.root_path
        when /the login page/i
            '/login'
        when /the events page/i
            url_helpers.events_path
        when /the representatives page/i
            url_helpers.representatives_path
        end
    end

    def event_paths(page_name)
        case page_name
        when /the event show page/i
            url_helpers.event_path(Event.first)
        when /the new event page/i
            url_helpers.new_my_event_path
        when /the edit event page/i
            url_helpers.edit_my_event_path(Event.first)
        end
    end

    def news_item_paths(page_name)
        case page_name
        when /the new news item page/i
            new_news_item_path
        when /the edit news item page/i
            edit_news_item_path
        end
    end

    def map_paths(page_name)
        case page_name
        when /the map page/i
            url_helpers.root_path
        when /the state map page for "([^"]+)"/
            state_symbol = Regexp.last_match(1)
            url_helpers.state_map_path(state_symbol: state_symbol)
        end
    end

    def new_news_item_path
        representative = Representative.first || Representative.create!(name: 'Test Representative')
        "/representatives/#{representative.id}/my_news_item/new"
    end

    def edit_news_item_path
        representative = Representative.first || Representative.create!(name: 'Test Representative')
        news_item = representative.news_items.first || NewsItem.create!(
            representative: representative,
            title:          'Test News Item',
            description:    'Test Description',
            link:           'https://example.com'
        )
        "/representatives/#{representative.id}/my_news_item/#{news_item.id}/edit"
    end

    def get_generic_path(page_name)
        return unless page_name =~ /the (.*) page/i

        path_bits = Regexp.last_match(1).strip.tr(' ', '_')
        method = :"#{path_bits}_path"
        url_helpers.public_send(method) if url_helpers.respond_to?(method)
    end
end

World(NavigationHelpers)
