class AddDetailsToTweets < ActiveRecord::Migration[8.1]
  def change
    add_column :tweets, :username, :string
    add_column :tweets, :content, :text
  end
end
