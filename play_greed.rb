require_relative 'greed'

players = 0
until players > 1
    print "Enter number of players: "
    players = gets.chomp.to_i
    if players < 2 
        puts "Please enter at least 2 players to play greed!"
    end
end

Greed.new(players).game