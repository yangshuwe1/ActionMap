# frozen_string_literal: true

class Representative < ApplicationRecord
    has_many :news_items, dependent: :delete_all

    def self.geocodio_api_to_representative_params(geo_result)
        Array(geo_result['results']).flat_map { |res| extract_representatives(res) }
    end

    private_class_method def self.extract_representatives(res)
        fields = res['fields'] || {}
        (fields['congressional_districts'] || []).flat_map do |district|
            (district['current_legislators'] || []).map do |leg|
                create_or_update_representative(leg, district['name'])
            end
        end
    end

    private_class_method def self.create_or_update_representative(leg, district_name)
        rep_attr = create_rep_attributes(leg, district_name)

        Rails.logger.info "Creating representative: #{rep_attr[:name]}, #{rep_attr[:ocdid]}, #{rep_attr[:title]}"

        Representative.find_or_initialize_by(ocdid: rep_attr[:ocdid]) do |r|
            r.assign_attributes(rep_attr)
            r.update(rep_attr)
        end
    end

    private_class_method def self.parse_address(address)
        address_match = address.match(/(?<street>.+)\s+(?<city>[A-Za-z\s]+?)\s+(?<state>[A-Z]{2})\s+(?<zip>\d{5})/)

        if address_match
            {
                street: address_match[:street],
                city:   address_match[:city],
                state:  address_match[:state],
                zip:    address_match[:zip]
            }
        else
            { street: nil, city: nil, state: nil, zip: nil }
        end
    end

    # rubocop: disable Metrics/AbcSize
    private_class_method def self.create_rep_attributes(leg, district_name)
        parsed_address = parse_address(leg['contact']['address'].to_s)
        {
            name:      "#{leg['bio']['first_name']} #{leg['bio']['last_name']}",
            ocdid:     leg['references']['bioguide_id'],
            title:     "#{leg['type']} (#{district_name})",
            party:     leg['bio']['party'].to_s,
            photo_url: leg['bio']['photo_url'].to_s
        }.merge(parsed_address)
    end
    # rubocop: enable Metrics/AbcSize
end
