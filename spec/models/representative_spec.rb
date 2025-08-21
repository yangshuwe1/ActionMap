# frozen_string_literal: true

GEOCODIO_MOCK_RESULT = {
    'results' => [
        {
            'fields' => {
                'congressional_districts' => [
                    {
                        'name'                => 'California 1st District',
                        'current_legislators' => [
                            {
                                'type'       => 'representative',
                                'bio'        => {
                                    'last_name'  => 'Doe',
                                    'first_name' => 'John',
                                    'party'      => 'Democrat',
                                    'photo_url'  => 'https://something.com/john-doe.png'
                                },
                                'contact'    => {
                                    'address' => '24 Jump St Sometown CA 12345-6789'
                                },
                                'references' => {
                                    'bioguide_id' => 'A000111'
                                }
                            }
                        ]
                    }
                ]
            }
        }
    ]
}.freeze

GEOCODIO_MOCK_RESULT_NA = {
    'results' => [
        {
            'fields' => {
                'congressional_districts' => [
                    {
                        'name'                => 'California 1st District',
                        'current_legislators' => [
                            {
                                'type'       => 'representative',
                                'bio'        => {
                                    'last_name'  => 'Doe',
                                    'first_name' => 'John',
                                    'party'      => 'Democrat',
                                    'photo_url'  => 'https://something.com/john-doe.png'
                                },
                                'contact'    => {
                                    'address' => ''
                                },
                                'references' => {
                                    'bioguide_id' => 'A000111'
                                }
                            }
                        ]
                    }
                ]
            }
        }
    ]
}.freeze

require 'rails_helper'

RSpec.describe Representative, type: :model do
    describe 'Representative.geocodio_api_to_representative_params' do
        let(:geocodio_result_a) { GEOCODIO_MOCK_RESULT }
        let(:geocodio_result_na) { GEOCODIO_MOCK_RESULT_NA }

        it 'creates a representative with the correct attributes given an address' do
            representatives = Representative.geocodio_api_to_representative_params(geocodio_result_a)
            rep = representatives.first

            expect(representatives.count).to eq(1)

            expect(rep.name).to eq('John Doe')
            expect(rep.ocdid).to eq('A000111')
            expect(rep.title).to eq('representative (California 1st District)')
            expect(rep.party).to eq('Democrat')
            expect(rep.photo_url).to eq('https://something.com/john-doe.png')
            expect(rep.street).to eq('24 Jump St')
            expect(rep.city).to eq('Sometown')
            expect(rep.state).to eq('CA')
            expect(rep.zip).to eq('12345')
        end
        it 'creates a representative with the correct attributes without an address' do
            representatives = Representative.geocodio_api_to_representative_params(geocodio_result_na)
            rep = representatives.first

            expect(representatives.count).to eq(1)

            expect(rep.name).to eq('John Doe')
            expect(rep.ocdid).to eq('A000111')
            expect(rep.title).to eq('representative (California 1st District)')
            expect(rep.party).to eq('Democrat')
            expect(rep.photo_url).to eq('https://something.com/john-doe.png')
            expect(rep.street).to be_nil
            expect(rep.city).to be_nil
            expect(rep.state).to be_nil
            expect(rep.zip).to be_nil
        end
    end
end
