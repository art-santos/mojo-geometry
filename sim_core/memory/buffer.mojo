from sim_core.types import Vector2D, Vector3D

struct ParticleBuffer2D:
    var count: Int
    var pos_x: List[Float64]
    var pos_y: List[Float64]
    var vel_x: List[Float64]
    var vel_y: List[Float64]
    var force_x: List[Float64]
    var force_y: List[Float64]
    var mass: List[Float64]

    def __init__(out self):
        self.count = 0
        self.pos_x = List[Float64]()
        self.pos_y = List[Float64]()
        self.vel_x = List[Float64]()
        self.vel_y = List[Float64]()
        self.force_x = List[Float64]()
        self.force_y = List[Float64]()
        self.mass = List[Float64]()

    def add_particle(mut self, x: Float64, y: Float64, vx: Float64, vy: Float64, m: Float64):
        self.pos_x.append(x)
        self.pos_y.append(y)
        self.vel_x.append(vx)
        self.vel_y.append(vy)
        self.force_x.append(0.0)
        self.force_y.append(0.0)
        self.mass.append(m)
        self.count += 1

    def clear_forces(mut self):
        for i in range(self.count):
            self.force_x[i] = 0.0
            self.force_y[i] = 0.0
