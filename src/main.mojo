from decimo.prelude import *
from decimo.rational.rational import Frac, Rational


struct Point(TrivialRegisterPassable):
    var x: Float64
    var y: Float64

    def __init__(out self, x: Float64, y: Float64):
        self.x = x
        self.y = y

    def distance(self, other: Point) -> Float64:
        var dx: Float64 = self.x - other.x
        var dy: Float64 = self.y - other.y
        return (dx * dx + dy * dy) ** 0.5


struct Circle(TrivialRegisterPassable):
    var center: Point
    var radius: Float64

    def __init__(out self, center: Point, radius: Float64):
        self.center = center
        self.radius = radius

    def area(self) -> Float64:
        return 3.141592653589793 * self.radius * self.radius

    def circumference(self) -> Float64:
        return 2.0 * 3.141592653589793 * self.radius


struct Rectangle(TrivialRegisterPassable):
    var top_left: Point
    var bottom_right: Point

    def __init__(out self, top_left: Point, bottom_right: Point):
        self.top_left = top_left
        self.bottom_right = bottom_right

    def width(self) -> Float64:
        return abs(self.bottom_right.x - self.top_left.x)

    def height(self) -> Float64:
        return abs(self.top_left.y - self.bottom_right.y)

    def area(self) -> Float64:
        return self.width() * self.height()

    def perimeter(self) -> Float64:
        return 2.0 * (self.width() + self.height())


def main() raises:
    var p1: Point = Point(0.0, 0.0)
    var p2: Point = Point(3.0, 4.0)

    var dist: Float64 = p1.distance(p2)
    print("Distance between p1 and p2:", dist)

    var circle: Circle = Circle(Point(0.0, 0.0), 5.0)
    print("Circle Area:", circle.area())
    print("Circle Circumference:", circle.circumference())

    var rect: Rectangle = Rectangle(Point(0.0, 10.0), Point(5.0, 0.0))
    print("Rectangle Area:", rect.area())
    print("Rectangle Perimeter:", rect.perimeter())

    print("\n--- Decimo Exact Sequence (3.7818 * 66.6...6) ---")
    var base = BigDecimal("3.7818")
    var multipliers = List[BigDecimal]()
    var decimal_results = List[BigDecimal]()
    var rational_results = List[Rational]()

    var sixes = String("66.6")

    var i = 1
    while True:
        var mult = BigDecimal(sixes)
        # precision=0 computes the EXACT product with NO rounding
        var prod = base.multiply(mult, precision=0)
        var rat = Rational.from_bigdecimal(prod)

        multipliers.append(mult^)
        decimal_results.append(prod.copy())
        rational_results.append(rat^)

        # Check if the exact product is an integer (denominator == 1)
        if rational_results[len(rational_results) - 1].denominator == BigInt(1):
            print(
                "Reached integer:",
                prod,
                "at step",
                i,
                "| Rational:",
                rational_results[len(rational_results) - 1],
            )
            break

        sixes += "6"
        i += 1
