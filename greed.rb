require_relative 'player'
require_relative 'dice_roll'

class Greed
    attr_reader :last_turn, :players
    def initialize(players)
        unless players.is_a? Integer
            raise ArgumentError.new("Player's count must be an integer")
        end
        @last_turn = false
        @players = []
        players.times do |n|
            @players << Player.new(n+1)
        end
    end

    def game
        puts "\nWelcome to your game of Greed!"
        #play turns until a player reaches 3000 points
        turn_no = 1
        until @last_turn 
            puts "\nTurn #{turn_no}:\n--------"
            turn
            for player in @players
                if player.points >= 3000
                    puts "\n--------\nALERT! We are now entering the final round with player #{player.name} at #{player.points} points!\n--------"
                    @last_turn = true
                end
            end
            turn_no += 1
        end
        #play final round and determine the winner
        turn
        winner = @players[0]
        for player in @players[1..-1]
            if player.points >= winner.points
                winner = player
            end
        end
        puts "\n--------\nCONGRATULATIONS player #{winner.name}! You have won this game of greed with #{winner.points} points!\n--------\n"
    end

    def turn
        #each turn each player rolls once
        for player in @players do
            DiceRoll.new(player).roll()
        end
    end      
end