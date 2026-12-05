# City outer size (including the wall): 12002
# Free layer inside the wall: 12001 (12002 - 1)
# Inner core (center): 12000 (12002 - 2 * wall_length)
# Calculates 2D and 3D grid data keeping all numbers rounded:
# - City (with wall): 12002 -> 144,048,000 (2D) / 1,728,864,000,000 (3D)
# - Wall:             1     -> 48,000 (2D)      / 864,000,000 (3D)
# - Free layer:       12001
# - Inner center:     12000 -> 144,000,000 (2D) / 1,728,000,000,000 (3D)

struct Grid2DData(TrivialRegisterPassable):
    var city_side: Int
    var free_layer_side: Int
    var center_side: Int
    var wall_length: Int
    var city_area: Int
    var wall_area: Int
    var internal_area: Int

    def __init__(
        out self,
        city_side: Int = 0,
        free_layer_side: Int = 0,
        center_side: Int = 0,
        wall_length: Int = 0,
        city_area: Int = 0,
        wall_area: Int = 0,
        internal_area: Int = 0,
    ):
        self.city_side = city_side
        self.free_layer_side = free_layer_side
        self.center_side = center_side
        self.wall_length = wall_length
        self.city_area = city_area
        self.wall_area = wall_area
        self.internal_area = internal_area


struct CubeParts(TrivialRegisterPassable):
    var city_side: Int
    var free_layer_side: Int
    var center_side: Int
    var city_volume: Int
    var internal_volume: Int
    var wall_volume: Int
    var edge_cells: Int

    def __init__(
        out self,
        city_side: Int = 0,
        free_layer_side: Int = 0,
        center_side: Int = 0,
        city_volume: Int = 0,
        internal_volume: Int = 0,
        wall_volume: Int = 0,
        edge_cells: Int = 0,
    ):
        self.city_side = city_side
        self.free_layer_side = free_layer_side
        self.center_side = center_side
        self.city_volume = city_volume
        self.internal_volume = internal_volume
        self.wall_volume = wall_volume
        self.edge_cells = edge_cells


def center_grid_reduction(
    sides: Int, wall_length: Int = 1, dimensions: Int = 2
) -> Int:
    var free_layer_side = sides - wall_length
    var center_side = free_layer_side - wall_length
    if center_side <= 0:
        return 0
    return center_side ** dimensions


def calculate_grid_2d_data(
    sides: Int, wall_length: Int = 1
) -> Grid2DData:
    if sides <= 0:
        return Grid2DData()

    # City outer side = 12002 (includes wall)
    # Free layer = 12001 (1 layer step inward)
    # Center = 12000 (inner core)
    var free_layer_side = sides - wall_length
    var center_side = free_layer_side - wall_length
    if center_side <= 0:
        return Grid2DData()

    var internal_area = center_grid_reduction(sides, wall_length=wall_length, dimensions=2)
    var wall_area = 4 * wall_length * center_side
    var city_area = internal_area + wall_area

    return Grid2DData(
        city_side=sides,
        free_layer_side=free_layer_side,
        center_side=center_side,
        wall_length=wall_length,
        city_area=city_area,
        wall_area=wall_area,
        internal_area=internal_area,
    )


def calculate_cube_parts(
    sides: Int, wall_length: Int = 1
) -> CubeParts:
    if sides <= 0:
        return CubeParts()

    var k = wall_length
    var free_layer_side = sides - k
    var center_side = free_layer_side - k
    if center_side <= 0:
        return CubeParts()

    var internal_volume = center_side ** 3
    var wall_volume = 6 * k * (center_side ** 2)
    var edge_cells = 12 * (k ** 2) * center_side
    var city_volume = internal_volume + wall_volume

    return CubeParts(
        city_side=sides,
        free_layer_side=free_layer_side,
        center_side=center_side,
        city_volume=city_volume,
        internal_volume=internal_volume,
        wall_volume=wall_volume,
        edge_cells=edge_cells,
    )


def main():
    var wall_length = 1
    var city_grid = 12002

    # 2D Grid calculation
    var grid_2d = calculate_grid_2d_data(city_grid, wall_length=wall_length)
    print("=== 2D Grid Data ===")
    print("City side (with wall):", grid_2d.city_side, "x", grid_2d.city_side)
    print("Free layer side:", grid_2d.free_layer_side, "x", grid_2d.free_layer_side)
    print("Internal center side:", grid_2d.center_side, "x", grid_2d.center_side)
    print("Wall length (border):", grid_2d.wall_length)
    print("City area (12002 with wall):", grid_2d.city_area)
    print("Wall area:", grid_2d.wall_area)
    print("Internal area (center 12000):", grid_2d.internal_area)

    print("\n=== 3D Cube Data ===")
    var cube = calculate_cube_parts(city_grid, wall_length=wall_length)
    print("City cube size (with wall):", cube.city_side, "x", cube.city_side, "x", cube.city_side)
    print("Free layer size:", cube.free_layer_side, "x", cube.free_layer_side, "x", cube.free_layer_side)
    print("Internal center size:", cube.center_side, "x", cube.center_side, "x", cube.center_side)
    print("Wall length (border):", wall_length)
    print("City volume (12002 with wall):", cube.city_volume)
    print("Wall volume (6 faces):", cube.wall_volume)
    print("Internal volume (center 12000):", cube.internal_volume)
    print("Edge cells:", cube.edge_cells)
