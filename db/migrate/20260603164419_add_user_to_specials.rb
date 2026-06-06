class AddUserToSpecials < ActiveRecord::Migration[7.2]
  def change
    add_reference :specials, :user, null: false, foreign_key: true
  end
end
