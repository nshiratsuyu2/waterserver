class MapsController < ApplicationController
  def index
    # 住所(location)が空ではないツイートをすべて取得する
    @tweets = Tweet.where.not(location: [nil, ""])
  end
end