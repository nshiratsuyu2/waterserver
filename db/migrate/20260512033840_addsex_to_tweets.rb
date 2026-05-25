class AddsexToTweets < ActiveRecord::Migration[8.1]
  def change
    add_column :tweets, :location, :string
    add_column :tweets, :sex, :string
    add_column :tweets, :age, :string
  end
end
