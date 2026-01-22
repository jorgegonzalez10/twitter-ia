class CreateTweets < ActiveRecord::Migration[7.1]
  def change
    create_table :tweets do |t|
      t.text :text_original
      t.text :text_shortener
      t.integer :output_token
      t.integer :input_token

      t.timestamps
    end
  end
end
