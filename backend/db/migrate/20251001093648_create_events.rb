class CreateEvents < ActiveRecord::Migration[8.0]
  def change
    create_table :events do |t|
      t.string :title
      t.text :description
      t.string :event_type
      t.string :city
      t.datetime :date
      t.float :lat
      t.float :lng

      t.timestamps
    end
  end
end
