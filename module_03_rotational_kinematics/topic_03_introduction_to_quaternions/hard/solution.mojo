struct Result(TrivialRegisterPassable):
    var val1: Float64
    var val2: Float64

    def __init__(out self, val1: Float64 = 0.0, val2: Float64 = 0.0):
        self.val1 = val1
        self.val2 = val2

def solve(x1: Float64, y1: Float64, x2: Float64, y2: Float64) -> Result:
    # TODO: Implement your solution here
    return Result(0.0, 0.0)
