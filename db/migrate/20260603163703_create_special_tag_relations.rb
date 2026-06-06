class CreateSpecialTagRelations < ActiveRecord::Migration[7.2]
  def change
    create_table :special_tag_relations do |t|
      t.references :special, null: false, foreign_key: true
      t.references :tag, null: false, foreign_key: true

      t.timestamps
    end
  end
end
