class AddImageUrlToCountryAndTitle < ActiveRecord::Migration[7.1]
  def change
    add_column :countries, :image_url, :string
    add_column :titles, :image_url, :string
  end
end

