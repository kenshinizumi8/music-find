class TweetsController < ApplicationController
     before_action :authenticate_user!, only: [:new, :create, :edit, :update, :destroy]
  def after_sign_in_path_for(resource)
    tweets_path
  end

  def index
    @tweets = Tweet.includes(:user, :tags)

    @genre_tags = Tag.where(category: "genre")
    @mood_tags = Tag.where(category: "mood")

    if params[:tag_ids]
      @tweets = []

      params[:tag_ids].each do |key, value|
        if value == "1"
          tag_tweets = Tag.find_by(name: key).tweets
          @tweets = @tweets.empty? ? tag_tweets : @tweets & tag_tweets
        end
      end
    end
    if params[:search].present?
      @tweets = @tweets.joins(:user).where(
       "tweets.name LIKE ? OR tweets.image LIKE ? OR users.username LIKE ?OR tweets.about LIKE ?",
       "%#{params[:search]}%",
       "%#{params[:search]}%",
       "%#{params[:search]}%",
       "%#{params[:search]}%"
        )
    end
  
    @tweets = @tweets.all
  end
  
   def show
    @tweet = Tweet.find(params[:id])
   end

   def new
      @tweet = Tweet.new
      @genre_tags = Tag.where(category: "genre")
      @mood_tags = Tag.where(category: "mood")
   end

   def create
      @tweet = current_user.tweets.create(tweet_params)
      redirect_to tweets_path
   end

   def edit
      @tweet = current_user.tweets.find(params[:id])
      @genre_tags = Tag.where(category: "genre")
      @mood_tags = Tag.where(category: "mood")
   end

   def destroy
    tweet = current_user.tweets.find(params[:id])
    tweet.destroy
    redirect_to action: :index
   end

   def update
    tweet = current_user.tweets.find(params[:id])
    if tweet.update(tweet_params)
      redirect_to tweets_path
    else
      redirect_to :action => "new"
    end
   end

   

   private

   def tweet_params
      params.require(:tweet).permit(:name, :about,:image, :link, tag_ids: [])
   end
 end
