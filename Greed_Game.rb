class DiceGame

  # Defines a score attribute (Hash) which will keep track of scores of all players, initialized to zero
  # Players attribute (Integer) which denotes the number of players
  def initialize(players)
    @scores = Hash.new(0)
    @players = players
    for i in 1..@players
      @scores[i] = 0
    end
  end

  def roll_dice(num)
    num.times.map { 1 + Random.rand(6) }
  end

  def display_scores(turn)
    puts "-------------"
    puts "Score after Round ##{turn}: "
    @scores.each do |player, score|
      puts("Player #{player} : #{score}")
    end
    puts "-------------"
  end

  # Function used to get a yes/no response from the user
  # Loops until valid input is given
  def get_binary_response
    loop do
      response = STDIN.gets&.chomp
      raise("No input") if response.nil?
      return true if response == "y"
      return false if response == "n"
      print "Please enter 'y' or 'n': "
    end
  end

  # scoring helpers (kept above round_play to avoid any ordering issues)
  def subscore(points_per_triplet, points_individual, cnt, dice_face_value)
    triplet_count = (cnt / 3)
    individual_count = cnt % 3
    triplet_score = triplet_count * points_per_triplet
    individual_score  = individual_count * points_individual
    score = triplet_score + individual_score
    scoring_dices = []
    scoring_dices = scoring_dices + Array.new(3, dice_face_value) if triplet_score > 0
    scoring_dices = scoring_dices + Array.new(individual_count, dice_face_value) if individual_score > 0
    [score, scoring_dices]
  end

  # calculate_roll_score implements the core scoring logic
  def calculate_roll_score(dice)
    score = 0
    scoring_dices = []

    for dice_face_value in 1..6
      cnt = dice.count(dice_face_value)
      case dice_face_value
      when 1
        current_face_score, current_scoring_dices = subscore(1000,100, cnt, dice_face_value)
      when 5
        current_face_score, current_scoring_dices = subscore(500,50, cnt, dice_face_value)
      else
        current_face_score, current_scoring_dices = subscore(dice_face_value * 100,0, cnt, dice_face_value)
      end
      score += current_face_score
      scoring_dices += current_scoring_dices
    end
    [score, scoring_dices]
  end

  def round_play(player)
    dice_to_be_rolled = 5
    round_score = 0
    while true
      current_roll = roll_dice(dice_to_be_rolled)
      current_score, scoring_dices = calculate_roll_score(current_roll)
      round_score += current_score
      puts "Player #{player} rolls: #{current_roll.join(', ')}"
      puts "Score in this round: #{round_score}"
      puts "Total Score: #{@scores[player]}"

      if scoring_dices.length == 5
        print "All dices are scoring. Do you want to be greedy and roll again? (y/n) "
        if get_binary_response
          dice_to_be_rolled = 5
        else
          break
        end
      end
      break if dice_to_be_rolled == scoring_dices.length

      if current_score > 0
        print "Do you want to roll the non-scoring #{dice_to_be_rolled - scoring_dices.length} dice? (y/n) "
        get_binary_response ? (dice_to_be_rolled = dice_to_be_rolled - scoring_dices.length) : break
      else
        puts "Player #{player} lost their points due to non-scoring roll"
        return 0
      end
      puts ""
    end
    round_score
  end

  def is_final_round?
    @scores.any? do
      |player,score|
      score >= 3000
    end
  end

  def start_game
    current_round = 1
    final_round = false
    loop do
      puts "Round #{current_round}:"
      puts "-------------"
      if final_round
        puts "One of the players has score > 3000 so this will be the last round\n\n"
      end
      (1..@players).each do |player|
        score = round_play(player)
        if @scores[player] >= 300 || score >= 300
          @scores[player] += score
        end
        puts ""
      end
      display_scores(current_round)
      if final_round
         winner = @scores.max_by { |player, score| score }
         puts "Winner is Player #{winner[0]} with score #{winner[1]}!"
         break 
      end
      final_round = is_final_round?
      current_round += 1
      puts ""
    end
  end

end

print("Enter number of players: ")
players = Integer(gets.chomp)

game = DiceGame.new(players)
game.start_game