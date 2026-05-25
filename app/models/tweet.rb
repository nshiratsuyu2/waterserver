class Tweet < ApplicationRecord
  # Links the tweet to the user who posted it
  belongs_to :user
  # Connects Active Storage to accept a file attachment
  has_one_attached :image
# 🚀 ADD THIS LINE BELOW:
  has_many :likes, dependent: :destroy
  has_many :comments, dependent: :destroy

  # Tagging Relationships (Join Table Setup)
  has_many :tweet_tag_relations, dependent: :destroy
  has_many :tags, through: :tweet_tag_relations, dependent: :destroy
  
end
