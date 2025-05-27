class CreateCountries < ActiveRecord::Migration[8.0]
  def change
    create_table :countries do |t|
      t.string :name
      t.string :fifa_code
      t.string :continent

      t.timestamps
    end
  end
end
