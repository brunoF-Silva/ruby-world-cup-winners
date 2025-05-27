class CreateTitles < ActiveRecord::Migration[8.0]
  def change
    create_table :titles do |t|
      t.integer :year
      t.string :host_country
      t.string :top_scorer
      t.references :country, null: false, foreign_key: true

      t.timestamps
    end
  end
end
