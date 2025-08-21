# frozen_string_literal: true

require 'geocodio/gem'

class SearchController < ApplicationController
    def search
        @show_results    = false
        @representatives = []

        return render_search if address.blank?

        @representatives = lookup_representatives(address)
        @show_results = true
        render_search
    rescue StandardError => e
        log_geocodio_error(e)
        flash.now[:alert] = "We couldn't look up that address. Please try again."
        @representatives = []
        @show_results = true
        render_search
    end

    private

    def address
        params[:address].to_s.strip
    end

    def lookup_representatives(addr)
        result = geocodio_client.geocode([addr], ['cd'])
        reps   = Representative.geocodio_api_to_representative_params(result)
        Array(reps).compact
    end

    def geocodio_client
        @geocodio_client ||= Geocodio::Gem.new(geocodio_api_key)
    end

    def geocodio_api_key
        Rails.application.credentials.dig(Rails.env.to_sym, :GEOCODIO_API_KEY)
    end

    def log_geocodio_error(error)
        Rails.logger.error("[SearchController#search] geocodio lookup failed: #{error.class}: #{error.message}")
    end

    def render_search
        render 'representatives/search'
    end
end
