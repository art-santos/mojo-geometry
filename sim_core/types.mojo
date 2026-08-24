from sys import simdbitwidth

struct Vector2D(TrivialRegisterPassable):
    var x: Float64
    var y: Float64

    @always_inline
    def __init__(out self, x: Float64 = 0.0, y: Float64 = 0.0):
        self.x = x
        self.y = y

    @always_inline
    def __add__(self, other: Vector2D) -> Vector2D:
        return Vector2D(self.x + other.x, self.y + other.y)

    @always_inline
    def __sub__(self, other: Vector2D) -> Vector2D:
        return Vector2D(self.x - other.x, self.y - other.y)

    @always_inline
    def __mul__(self, scalar: Float64) -> Vector2D:
        return Vector2D(self.x * scalar, self.y * scalar)

    @always_inline
    def squared_norm(self) -> Float64:
        return self.x * self.x + self.y * self.y

    @always_inline
    def norm(self) -> Float64:
        return (self.x * self.x + self.y * self.y) ** 0.5


struct Vector3D(TrivialRegisterPassable):
    var x: Float64
    var y: Float64
    var z: Float64

    @always_inline
    def __init__(out self, x: Float64 = 0.0, y: Float64 = 0.0, z: Float64 = 0.0):
        self.x = x
        self.y = y
        self.z = z

    @always_inline
    def __add__(self, other: Vector3D) -> Vector3D:
        return Vector3D(self.x + other.x, self.y + other.y, self.z + other.z)

    @always_inline
    def __sub__(self, other: Vector3D) -> Vector3D:
        return Vector3D(self.x - other.x, self.y - other.y, self.z - other.z)

    @always_inline
    def __mul__(self, scalar: Float64) -> Vector3D:
        return Vector3D(self.x * scalar, self.y * scalar, self.z * scalar)

    @always_inline
    def squared_norm(self) -> Float64:
        return self.x * self.x + self.y * self.y + self.z * self.z

    @always_inline
    def norm(self) -> Float64:
        return (self.x * self.x + self.y * self.y + self.z * self.z) ** 0.5
