require "open-uri"
require "json"

class GamesController < ApplicationController
  def new
    @letters = Array.new(10) { ("A".."Z").to_a.sample }
  end

  def score
    @word = params[:word]
    @letters = params[:letters].chars
    @word_letters = @word.upcase.chars

    available_letters = @letters.dup
    @score = true

    @word_letters.each do |letter|
      if available_letters.include?(letter)
        available_letters.delete_at(available_letters.index(letter))
      else
        @score = false
        break
      end
    end

    if @score == true
      url = "https://dictionary.lewagon.com/#{@word}"
      response = URI.open(url).read
      result = JSON.parse(response)

      @score = result["found"]
    end

    if @score == true
      @message = "Congratulations! #{@word} is a valid English word!"
    else
      @message = "Sorry but #{@word} does not seem to be a valid English word..."
    end
  end
end
