class Tag < ApplicationRecord
    validates :name, presence: true
    has_many :tweet_tag_relations, dependent: :destroy
    has_many :tweets,  through: :tweet_tag_relations, dependent: :destroy
    has_many :special_tag_relations, dependent: :destroy
    has_many :specials, through: :special_tag_relations
end
