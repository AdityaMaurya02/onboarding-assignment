class Player
    attr_accessor :name, :points
    def initialize(name)
        unless name.is_a? Integer
            raise ArgumentError.new("Name must be an integer")
        end
        @name = name
        @points = 0
    end
end