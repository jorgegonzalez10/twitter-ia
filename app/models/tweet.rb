class Tweet < ApplicationRecord
  broadcasts_to ->(tweet) {"tweet_#{tweet.id}"}
end
