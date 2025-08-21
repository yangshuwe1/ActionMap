# frozen_string_literal: true

class AddProfileFieldsToRepresentatives < ActiveRecord::Migration[7.2]
    def change
        add_column :representatives, :street, :string unless column_exists?(:representatives, :street)
        add_column :representatives, :city,      :string unless column_exists?(:representatives, :city)
        add_column :representatives, :state,     :string unless column_exists?(:representatives, :state)
        add_column :representatives, :zip,       :string unless column_exists?(:representatives, :zip)
        add_column :representatives, :party,     :string unless column_exists?(:representatives, :party)
        add_column :representatives, :photo_url, :string unless column_exists?(:representatives, :photo_url)
    end
end
