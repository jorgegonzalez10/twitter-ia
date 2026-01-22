class FetchOpenaiJob < ApplicationJob
  queue_as :default

  def perform(tweet)
    OpenaiFetchApiService.new(tweet).call
    Turbo::StreamsChannel.broadcast_replace_to(
      "tweet_#{tweet.id}",                      #Recibe como primer argumento el nombre del canal o websocket del show, y como segundo argumento recibe un key|value
      target: "tweet_shortener",                # Recibe como value el nombre del turbo frame tag
      partial: "tweets/tweet",              #Recibe la ruta y noombre del partinal(sin el _)
      locals: {tweet: tweet}
    )

  end
end
