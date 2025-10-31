class DiceRoll
  attr_accessor :values, :throw, :score

  def initialize(player)
    @num_of_dice = 5
    @throw = []
    @score = 0
    @player = player
  end

  def to_s(scoring_roll)
    if scoring_roll
      "Score in this round: #{@score}\nTotal score: #{@score + @player.points}\n"
    else
      "Score in this round: 0\nTotal score: #{@player.points}\n"
    end
  end

  def roll
    #each player roll is their turn with multiple throws until the player decides to keep their score or throw their final throw
    #when a player is allowed to score (over 300 points this round or previous rounds), there are dice to throw and the player has scored this round
    #they have an opetion to keep (end their turn) or roll again
    if (@player.points >= 300 || @score >= 300) && @num_of_dice > 0 && @score != 0
      puts to_s(true)
      print "Do you want to roll the non-scoring #{@num_of_dice} dice? (y/n): "
      user_input = gets.chomp.downcase
      if user_input == "n"
        @player.points += @score
        return 
      elsif user_input != "y"
        roll
      end
    #if the player has scored this round and there are no dice left add the score to player points and end their turn
    elsif (@player.points >= 300 || @score >= 300) && score != 0 && @num_of_dice == 0
      @player.points += @score
      return
    #if a player has no dice left and has failed to meet previous conditions their turn ends with no score added
    elsif @num_of_dice == 0 
      puts "#{@player.name} failed to score 300 in this round!\nBetter luck next time!\n"
      return
    end
    @throw = []
    @num_of_dice.times{@throw << rand(1..6)}
    puts "\nPlayer #{@player.name} rolls: #{@throw.join(", ")}"
    throw_score_conv()
  end

  def throw_score_conv()
    #check for scoring dice and convert them to score for the round
    @num_of_dice = 0
    starting_score = @score
    check_for_triples()
    check_for_ones()
    check_for_fives()
    @num_of_dice = @throw.length()
    unless starting_score == @score
      if (@player.points < 300 && @score < 300)
        puts to_s(true)
        puts "Failed to score 300 in first round, rolling again!"
      end
      roll
      return
    end
    #if we throw with no scoring dice we end the players turn by not calling 'roll'
    puts to_s(false)
  end

  def check_for_triples()
    num = 1
    until num == 7 do
      if @throw.count(num) >= 3
        3.times {@throw.delete_at(@throw.index(num))}
        if num == 1
          @score += 1000
        elsif num == 5
          @score += 500
        else 
          @score += (100*num)
        end
      else
        num += 1
      end
    end
  end

  def check_for_ones()
    until @throw.count(1) <=0
      @throw.delete_at(@throw.index(1))
      @score += 100
    end
  end

  def check_for_fives()
    until @throw.count(5) <=0
      @throw.delete_at(@throw.index(5))
      @score += 50
    end
  end
end
