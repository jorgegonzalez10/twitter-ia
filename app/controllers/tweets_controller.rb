class TweetsController < ApplicationController
  def index
    @tweet = Tweet.new
  end

  def show
    @tweet = Tweet.find(params[:id])
  end

  def new
    @tweet = Tweet.new
  end

  def create
    @tweet = Tweet.new(tweets_params)

    if @tweet.save!
      FetchOpenaiJob.perform_later(@tweet)
      redirect_to @tweet
    else
      render :new, status: :unprocessable_entinty
    end
  end

  private

  def tweets_params
  params.require(:tweet).permit(:text_original)
  end
end
