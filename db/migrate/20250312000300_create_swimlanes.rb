class CreateSwimlanes < ActiveRecord::Migration[8.0]
  def change
    create_table :swimlanes do |t|
      t.string :title
      t.integer :order
      t.belongs_to :board, null: false, foreign_key: true

      t.timestamps
    end
  end
end
