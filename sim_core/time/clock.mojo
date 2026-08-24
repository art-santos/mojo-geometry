struct SimulationClock(TrivialRegisterPassable):
    var time: Float64
    var dt: Float64
    var step: Int

    @always_inline
    def __init__(out self, dt: Float64 = 0.001):
        self.time = 0.0
        self.dt = dt
        self.step = 0

    @always_inline
    def advance(mut self):
        self.time += self.dt
        self.step += 1
