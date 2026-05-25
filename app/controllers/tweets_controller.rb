class TweetsController < ApplicationController
  # Require user to log in before viewing or posting tweets
  before_action :authenticate_user!

  def index
    @tweets = Tweet.all
    search = params[:search]
    
    # Filter tweets by matching content (swapped body for content)
    @tweets = @tweets.joins(:user).where("content LIKE ?", "%#{search}%") if search.present?
    
    # Pagination: Display 3 tweets per page
    @tweets = @tweets.page(params[:page]).per(3)
  end

  def new
    @tweet = Tweet.new
  end

  def create
    tweet = Tweet.new(tweet_params)
    tweet.user_id = current_user.id # Link the tweet to the logged-in user

    if tweet.save
      redirect_to :action => "index"
    else
      redirect_to :action => "new"
    end
  end

  def show
    @tweet = Tweet.find(params[:id])
    # 🚀 Add these two lines to load comments and build the form
    @comments = @tweet.comments
    @comment = Comment.new
  end

  def edit
    @tweet = Tweet.find(params[:id])
  end

  def update
    tweet = Tweet.find(params[:id])
    if tweet.update(tweet_params)
      redirect_to :action => "show", :id => tweet.id
    else
      redirect_to :action => "new"
    end
  end

  def destroy
    tweet = Tweet.find(params[:id])
    tweet.destroy
    redirect_to action: :index
  end
  
    private

  def tweet_params
    # 💥 現状 :body などになっている部分を、実際に使っている項目名に書き換えます
    params.require(:tweet).permit(:title, :location, :content, :image, tag_ids: [])
  end

end
