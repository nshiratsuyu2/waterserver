class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Relationships
  has_many :tweets, dependent: :destroy 
  has_many :likes, dependent: :destroy
  has_many :liked_tweets, through: :likes, source: :tweet
  has_many :comments, dependent: :destroy

  # 追記ここから
     has_one_attached :image 
  #ここまで

  # Helper method for checking likes status
  def already_liked?(tweet)
    self.likes.exists?(tweet_id: tweet.id)
  end
end
