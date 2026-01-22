class OpenaiFetchApiService

  def initialize(tweet)
    @tweet = tweet
  end

  def call
    @text_shortener = RubyLLM.chat
    @response = @text_shortener.ask("resume el contenido de #{@tweet.text_original} en 280 caracteres")
    @tweet.text_shortener = @response.content
    @tweet.output_token = @response.output_tokens
    @tweet.input_token = @response.input_tokens
    @tweet.update(text_shortener: @response.content, output_token: @response.output_tokens, input_token: @response.input_tokens )
  end
end
