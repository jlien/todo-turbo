class CreateTodos < ActiveRecord::Migration[8.0]
  def change
    create_table :todos do |t|
      t.string :title # in prod: unique true, scoped to user
      t.boolean :completed

      t.timestamps
    end
  end
end
