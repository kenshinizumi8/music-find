class CreateSpecials < ActiveRecord::Migration[7.2]
  def change
    create_table :specials do |t|
      t.string :name
      t.text :about
      t.string :image
      t.text :link

      t.timestamps
    end
  end
end
