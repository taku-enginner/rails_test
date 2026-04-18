class CreateTasks < ActiveRecord::Migration[8.1]
  def change
    create_table :tasks do |t|
      t.string :name
      t.datetime :limit
      t.integer :status
      t.integer :priority

      t.timestamps
    end
  end
end
