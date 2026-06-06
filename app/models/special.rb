class Special < ApplicationRecord
    belongs_to :user

    has_many :special_tag_relations, dependent: :destroy

    has_many :tags, through: :special_tag_relations, dependent: :destroy
end
