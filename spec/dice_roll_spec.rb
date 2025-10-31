require_relative '../dice_roll'
require_relative '../player'

describe DiceRoll do
    before(:each) do
        @player = Player.new(1)
    end
    describe "do dice roll turn" do
        it "when we throw all 1s" do
            dice_roll = DiceRoll.new(@player)
            dice_roll.throw = [1,1,1,1,1]
            allow(dice_roll).to receive(:roll).and_return(nil)
            dice_roll.throw_score_conv()
            expect(dice_roll.score).to eq(1200)
        end
        it "when we throw non scoring dice" do
            dice_roll = DiceRoll.new(@player)
            dice_roll.throw = [2,3,4,6,2]
            allow(dice_roll).to receive(:roll).and_return(nil)
            dice_roll.throw_score_conv()
            expect(dice_roll.score).to eq(0)
        end
        it "when we throw 4 5s" do
            dice_roll = DiceRoll.new(@player)
            dice_roll.throw = [5,5,5,5,2]
            allow(dice_roll).to receive(:roll).and_return(nil)
            dice_roll.throw_score_conv()
            expect(dice_roll.score).to eq(550)
        end

        it "when we throw 3 5s and 2 1s" do
            dice_roll = DiceRoll.new(@player)
            dice_roll.throw = [5,5,5,1,1]
            allow(dice_roll).to receive(:roll).and_return(nil)
            dice_roll.throw_score_conv()
            expect(dice_roll.score).to eq(700)
        end

        it "when we throw 3 1s and 2 4s" do
            dice_roll = DiceRoll.new(@player)
            dice_roll.throw = [4,4,1,1,1]
            allow(dice_roll).to receive(:roll).and_return(nil)
            dice_roll.throw_score_conv()
            expect(dice_roll.score).to eq(1000)
        end
    end
end