# frozen_string_literal: true

require 'rails_helper'

FAKE_GEOCODIO_RESULT = {
    'results' => [
        {
            'fields' => {
                'congressional_districts' => [
                    { 'current_legislators' => [] }
                ]
            }
        }
    ]
}.freeze

RSpec.describe SearchController, type: :controller do
    describe 'GET #search' do
        let(:fake_geocodio_result) { FAKE_GEOCODIO_RESULT }
        it 'assigns @representatives and renders the search template' do
            fake_client = instance_double(Geocodio::Gem)
            allow(Geocodio::Gem).to receive(:new).and_return(fake_client)
            allow(fake_client).to receive(:geocode).and_return(fake_geocodio_result)

            get :search, params: { address: '24 Jump St' }

            expect(response).to render_template('representatives/search')
            expect(assigns(:representatives)).not_to be_nil
        end
    end
end
