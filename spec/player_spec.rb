require_relative "../player"

describe Player do
    describe "create" do
        context "correct arguements" do
            it "initializes correctly" do
                bob = Player.new(1)
                expect(bob.name).to eq(1)
                expect(bob.points).to eq(0)
            end
        end
        context "incorrect arguments" do
            it "returns an Argument error" do
                expect {Player.new(true)}.to raise_error(ArgumentError)
            end
        end
    end
end