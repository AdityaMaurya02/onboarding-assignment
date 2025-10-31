require_relative '../greed'

describe Greed do
    context "with players argument" do
        it "Two players" do
            players = 2
            game = Greed.new(players)
            expect(game.last_turn).to eq(false)
            expect(game.players[0].name).to eq(1)
            expect(game.players[1].name).to eq(2)
        end
    end
    context "without argument" do
        it "none given" do
            expect {Greed.new()}.to raise_error(ArgumentError)
        end
        it "non integer given" do
            expect {Greed.new("1")}.to raise_error(ArgumentError) 
            expect {Greed.new(true)}.to raise_error(ArgumentError)
        end
    end
end