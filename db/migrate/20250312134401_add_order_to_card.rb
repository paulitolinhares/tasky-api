class AddOrderToCard < ActiveRecord::Migration[8.0]
  def change
    add_column :cards, :order, :integer
  end
end
