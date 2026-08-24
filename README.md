# Ultimate Geometry & Physics Engine Master Syllabus

This package contains the complete, bottom-up learning path from basic geometry up to discrete differential topology, rotational kinematics, Minkowski collision math, and continuous field solvers for physics engines.

---

## 11-Module Master Syllabus (Subjects & Attached Challenges)

### Module 1: Euclidean Foundations & Trigonometry (The Basics)
*   **Topic 1: Euclidean Postulates & Planes**
    *   *Subject:* Points, line segments, rays, angles, and 2D Euclidean planes vs. spherical space.
    *   *Challenge:* Given $A(1,2)$ and $B(4,6)$, write a function that finds the midpoint $M$.
*   **Topic 2: Radians vs. Degrees**
    *   *Subject:* $2\pi \text{ rad} = 360^\circ$ conversion and Unit Circle coordinate mapping ($x=\cos\theta, y=\sin\theta$).
    *   *Challenge:* Given an angle $\theta$ in degrees, return its exact $(x,y)$ coordinate on the Unit Circle.
*   **Topic 3: Trigonometric Ratios**
    *   *Subject:* Right triangles (SOH CAH TOA), Sine, Cosine, Tangent, Secant, Cosecant, Cotangent.
    *   *Challenge:* Given a 2D velocity vector $(v_x, v_y)$, use right triangle trigonometry to calculate speed and angle.
*   **Topic 4: Resolving Quadrants (`atan2`)**
    *   *Subject:* Inverse trig functions ($\arcsin, \arccos, \arctan$) and quadrant resolution via `atan2(y, x)`.
    *   *Challenge:* **Codewars (Find Angle):** Given a target vector $(-5, -5)$, correctly output $225^\circ$ resolving all 4 quadrants without division-by-zero errors.
*   **Topic 5: Pythagorean Theorem**
    *   *Subject:* $a^2 + b^2 = c^2$ and Euclidean distance formula in 2D/3D space ($\sqrt{\Delta x^2 + \Delta y^2}$).
    *   *Challenge:* **Project Euler 39:** [Integer Right Triangles](https://projecteuler.net/problem=39) - *Pythagorean Triples & Perimeter Search.*
*   **Topic 6: Arbitrary Triangles**
    *   *Subject:* Law of Sines ($\frac{a}{\sin A} = \frac{b}{\sin B}$), Law of Cosines ($c^2 = a^2+b^2 - 2ab\cos C$), and Heron's Formula.
    *   *Challenge:* Write an Inverse Kinematics function for a 2-segment robotic arm to reach target $(x,y)$ using the Law of Cosines.
*   **Module 1 Capstone Challenge:** `The Virtual Compass` (Calculate 2D destination coordinates from origin, distance, and angle).

---

### Module 2: Analytic Geometry & Linear Algebra (Engine Language)
*   **Topic 1: Vectors vs. Points**
    *   *Subject:* Cartesian $(x,y,z)$ systems and the distinction between Points (Location) and Vectors (Magnitude + Direction).
    *   *Challenge:* Create a generic `Vector[N]` struct in Mojo that can hold an arbitrary number of float dimensions.
*   **Topic 2: Vector Arithmetic**
    *   *Subject:* Vector addition (head-to-tail), subtraction (displacement), and scalar multiplication.
    *   *Challenge:* **LeetCode 1041:** [Robot Bounded In Circle](https://leetcode.com/problems/robot-bounded-in-circle/) - *Implement explicit Euler position integration: $\vec{P}_{\text{new}} = \vec{P}_{\text{old}} + \vec{V} \cdot \Delta t$.*
*   **Topic 3: Vector Normalization**
    *   *Subject:* Calculating vector magnitude ($|v|$) and unit vectors ($\hat{v} = v / |v|$) safely against $0.0$.
    *   *Challenge:* Write a `normalize(v)` function that safely returns $(0,0,0)$ if the vector's length is $0.0$.
*   **Topic 4: The Dot Product (Algebraic)**
    *   *Subject:* Algebraic dot product ($\vec{u} \cdot \vec{v} = u_x v_x + u_y v_y + u_z v_z$).
    *   *Challenge:* Write a SIMD-optimized loop to calculate the dot product of two contiguous arrays of 1,000,000 vectors.
*   **Topic 5: The Dot Product (Geometric)**
    *   *Subject:* Geometric dot product ($\vec{u} \cdot \vec{v} = |\vec{u}||\vec{v}|\cos\theta$), angles, and scalar projections.
    *   *Challenge:* **LeetCode 593:** [Valid Square](https://leetcode.com/problems/valid-square/) - *Separate velocity into slide (parallel) and bounce (perpendicular) components.*
*   **Topic 6: The Cross Product**
    *   *Subject:* 3D Cross product, the Right-Hand Rule, surface normals, and torque ($\vec{\tau} = \vec{r} \times \vec{F}$).
    *   *Challenge:* Given 3 points forming a 3D triangle, calculate its normalized Surface Normal vector.
*   **Topic 7: 2D Matrices**
    *   *Subject:* $2 \times 2$ Identity matrices, matrix multiplication, 2D rotation and scale matrices.
    *   *Challenge:* Create a $2 \times 2$ matrix to rotate vector $(1,0)$ by $90^\circ$ to $(0,1)$.
*   **Topic 8: 4x4 Homogeneous Matrices**
    *   *Subject:* Homogeneous coordinates $(x,y,z,w)$, 4x4 Translation, Rotation, and View-Projection matrices.
    *   *Challenge:* Prove that translating point $(x,y,z,1)$ works while direction vector $(x,y,z,0)$ remains unchanged.
*   **Module 2 Capstone Challenge:** `The Transform Hierarchy` (Build a `Matrix4x4` struct to translate and rotate 3D points).

---

### Module 3: Rotational Kinematics (The Matrix Fix)
*   **Topic 1: Euler Angles & Gimbal Lock**
    *   *Subject:* Pitch, Yaw, Roll, order of operations, and degree-of-freedom loss (Gimbal Lock).
    *   *Challenge:* Write a test that multiplies $R_x(90^\circ) \cdot R_y(90^\circ) \cdot R_z(90^\circ)$ to mathematically demonstrate Gimbal Lock.
*   **Topic 2: Complex Rotations (2D)**
    *   *Subject:* Real vs. Imaginary components ($a + bi$) and $e^{i\theta} = \cos\theta + i\sin\theta$ rotation operators.
    *   *Challenge:* Implement a `Complex` struct and rotate a point by multiplying it by $e^{i\pi/4}$.
*   **Topic 3: Introduction to Quaternions**
    *   *Subject:* Hyper-complex extension ($w + xi + yj + zk$), relation $i^2 = j^2 = k^2 = ijk = -1$, and unit quaternions.
    *   *Challenge:* Create a `Quaternion(w, x, y, z)` struct and implement the normalization function $\hat{q} = \frac{q}{|q|}$.
*   **Topic 4: Quaternion Rotation**
    *   *Subject:* The Hamilton Product, Quaternion conjugates, inverses, and 3D point transformation $p' = q p q^{-1}$.
    *   *Challenge:* Implement the Hamilton Product algorithm to multiply two quaternions ($q_1 \times q_2$).
*   **Topic 5: SLERP**
    *   *Subject:* Linear Interpolation (LERP) vs. Spherical Linear Interpolation (SLERP) ($\frac{\sin((1-t)\Omega)}{\sin\Omega}q_1 + \frac{\sin(t\Omega)}{\sin\Omega}q_2$).
    *   *Challenge:* Write `slerp(q1, q2, t)` and print the resulting quaternion for $t = 0.5$ between two Y-axis rotations.
*   **Topic 6: Angular Velocity Integration**
    *   *Subject:* Angular velocity vectors ($\vec{\omega}$) and the quaternion derivative formula ($\dot{q} = \frac{1}{2}\omega q$).
    *   *Challenge:* Given a rigid body spinning at $\vec{\omega} = (0, 10, 0)$ rad/s, integrate its quaternion rotation over $\Delta t = 0.016$s.
*   **Module 3 Capstone Challenge:** `The Quaternion Rotor` (Smoothly interpolate between two 3D orientations without gimbal lock).

---

### Module 4: Computational Geometry Basics (Points, Lines, Rays)
*   **Topic 1: Lines and Rays**
    *   *Subject:* Implicit ($Ax+By+C=0$) vs. Parametric ($P(t) = P_0 + t\vec{d}$) line and ray equations.
    *   *Challenge:* Write an algorithm to find the $t$ value where ray $P(t) = P_0 + t\vec{d}$ intersects plane $y=0$.
*   **Topic 2: 2D Cross Product (Determinant)**
    *   *Subject:* $2 \times 2$ determinant formula and sign orientation ($>0$ Left, $<0$ Right).
    *   *Challenge:* **CSES 2189:** [Point Location Test](https://cses.fi/problemset/task/2189) - *Implement `orient2d(a, b, c)`.*
*   **Topic 3: Collinearity**
    *   *Subject:* Using 2D cross products to test if 3 points lie on the exact same line (Determinant = $0$).
    *   *Challenge:* **LeetCode 149:** [Max Points on a Line](https://leetcode.com/problems/max-points-on-a-line/) - *Find max collinear points using reduced slopes.*
*   **Topic 4: Barycentric Coordinates**
    *   *Subject:* Triangle weights $P = uA + vB + wC$ where $u+v+w=1$, and sub-triangle area ratios.
    *   *Challenge:* Given a 2D triangle with colored vertices (RGB), find the exact RGB blend for point $P$ inside it using barycentric weights.
*   **Module 4 Capstone Challenge:** `Ray-Triangle Intersection` (Möller–Trumbore algorithm).

---

### Module 5: Advanced Collision Math (The Industry Standard)
*   **Topic 1: Bounding Volumes**
    *   *Subject:* Min/Max logic for AABB, Radius checks for Bounding Spheres, Local vs. World space for OBB.
    *   *Challenge:* **LeetCode 836 / 223:** [Rectangle Overlap / Area](https://leetcode.com/problems/rectangle-overlap/) - *Write `check_aabb(box1, box2)`.*
*   **Topic 2 & 3: Minkowski Sums & Differences**
    *   *Subject:* Mathematical definitions $A \oplus B$ and $A \ominus B = A \oplus (-B)$, and the origin check ($0 \in A \ominus B$).
    *   *Challenge:* Subtract all vertices of Triangle B from Triangle A, plot the resulting Minkowski Difference polygon, and test if $(0,0)$ is inside.
*   **Topic 4: Support Functions**
    *   *Subject:* Defining convex shapes functionally via `get_furthest_point(direction)`.
    *   *Challenge:* Write `get_support(shape, direction)` for an Oriented Bounding Box (OBB).
*   **Topic 5: The GJK Algorithm**
    *   *Subject:* Building simplices (points, lines, triangles, tetrahedra) in Minkowski space to evaluate collisions.
    *   *Challenge:* Implement the core GJK simplex evolution loop to determine if the origin is enclosed.
*   **Topic 6: Expanding Polytope Algorithm (EPA)**
    *   *Subject:* Finding the closest face of the Minkowski simplex to the origin to determine penetration depth and normal.
    *   *Challenge:* Extend your GJK solver with an EPA loop to return the Minimum Translation Vector (MTV).
*   **Topic 7: Continuous Collision Detection (CCD)**
    *   *Subject:* High-velocity tunneling, swept volumes (Swept AABB, Swept Spheres), and Time-of-Impact (TOI).
    *   *Challenge:* Implement a TOI calculator for a moving sphere colliding with a static infinite plane.
*   **Module 5 Capstone Challenge:** `The GJK Solver` (Determine if two arbitrary 3D convex shapes intersect and return MTV).

---

### Module 6: Numerical Methods & Constraints (Making it Move)
*   **Topic 1: Ordinary Differential Equations (ODEs)**
    *   *Subject:* Newton's Second Law ($F=ma$), Velocity ($\frac{dx}{dt}$), Acceleration ($\frac{d^2x}{dt^2}$), Initial Value Problems.
    *   *Challenge:* Write a 1D physics solver for a falling body with gravity and air resistance ($F = mg - kv$).
*   **Topic 2: Symplectic Integrators**
    *   *Subject:* Explicit Euler, Implicit Euler, Symplectic Euler, and Velocity Verlet phase-space energy conservation.
    *   *Challenge:* Simulate an orbiting planet. Show that Explicit Euler spirals into the sun, while Symplectic Euler maintains a stable orbit.
*   **Topic 3: Runge-Kutta 4th Order (RK4)**
    *   *Subject:* The 4 evaluation stages ($k_1, k_2, k_3, k_4$) and weighted slope averaging.
    *   *Challenge:* Implement 4-stage RK4 integration for a swinging pendulum to demonstrate near-perfect energy conservation.
*   **Topic 4: Jacobian Matrices**
    *   *Subject:* Spatial constraint equations ($C(x_1, x_2) = 0$) and constraint derivatives (Jacobian $J$).
    *   *Challenge:* Calculate the $1 \times 6$ Jacobian matrix for a distance constraint between two 3D particles.
*   **Topic 5: Linear Complementarity Problems (LCP)**
    *   *Subject:* Non-penetration constraints ($C \ge 0$), constraint impulses ($\lambda$), and Projected Gauss-Seidel solvers.
    *   *Challenge:* Write a Projected Gauss-Seidel loop to resolve 5 stacked boxes resting on each other without vibrating.
*   **Topic 6: Position-Based Dynamics (PBD)**
    *   *Subject:* Direct position manipulation, PBD execution loop, and distance stiffness constraints.
    *   *Challenge:* Simulate a string of 10 particles. Use PBD to directly move positions to satisfy $D = 1.0$ distance constraints after the integration step.
*   **Module 6 Capstone Challenge:** `The Joint Constraint` (Project colliding velocities via a Jacobian matrix so objects bounce perfectly without gaining energy).

---

### Module 7: Graph Topology & Discrete Manifolds (Meshes)
*   **Topic 1: Graph Topology Basics**
    *   *Subject:* Definitions of Vertices ($V$), Edges ($E$), Faces ($F$), directed vs. undirected graphs, vertex valence.
    *   *Challenge:* Generate a cube mesh. Programmatically count $V, E, F$ and assert that $\chi = V - E + F = 2$.
*   **Topic 2 & 3: Euler's Characteristic & Topological Genus**
    *   *Subject:* $\chi = V - E + F = 2 - 2g$ and topological genus $g$ (holes).
    *   *Challenge:* Calculate $\chi$ for a torus mesh and mathematically prove $g=1$.
*   **Topic 4: Manifold Geometry**
    *   *Subject:* 2-manifold definition (every edge shared by exactly two faces), non-manifold edges, T-junctions, and butterfly vertices.
    *   *Challenge:* Given a raw "polygon soup" array of triangles, write an algorithm to find all "naked edges" (edges shared by only 1 face).
*   **Topic 5: Polygon Triangulation**
    *   *Subject:* Convex vs. Concave polygons, identifying "Ears", and Ear-Clipping triangulation ($O(N^2)$).
    *   *Challenge:* **Kattis - triangulating:** Implement the Ear-Clipping algorithm to decompose an arbitrary 2D simple polygon into triangles.
*   **Topic 6: The Half-Edge Data Structure (DCEL)**
    *   *Subject:* The twin-edge concept, DCEL struct definitions, and 1-ring neighborhood traversal.
    *   *Challenge:* Build a DCEL in Mojo. Write a function `get_vertex_neighbors(v)` that circles the 1-ring using `edge.twin.next`.
*   **Module 7 Capstone Challenge:** `Half-Edge Mesh Structure` (Build a Doubly Connected Edge List for $O(1)$ topological traversal).

---

### Module 8: Spatial Partitioning (Scaling to Millions)
*   **Topic 1: Spatial Hashing**
    *   *Subject:* Mapping 2D/3D float coordinates to 1D array indices via hash functions ($O(1)$ grid lookup).
    *   *Challenge:* Implement a 2D spatial hash map. Insert 1,000,000 particles and query all neighbors within radius $R$ in $O(1)$ time per particle.
*   **Topic 2 & 3: Quadtrees & Octrees**
    *   *Subject:* Recursive space subdivision (4 quadants in 2D, 8 octants in 3D), node capacity limits, and AABB range queries.
    *   *Challenge:* Build a Dynamic Octree. If a node exceeds $K=8$ particles, automatically allocate and split into 8 child octants.
*   **Topic 4: KD-Trees**
    *   *Subject:* Binary space partitioning along alternating axes (X, Y, Z) and recursive Nearest-Neighbor searching.
    *   *Challenge:* **CSES 2194 / Kattis nearestneighbor:** Construct a 3D KD-Tree over a point cloud and implement recursive Nearest-Neighbor search.
*   **Topic 5: Bounding Volume Hierarchies (BVH)**
    *   *Subject:* Trees of AABB bounding volumes, Surface Area Heuristic (SAH), and top-down vs. bottom-up construction.
    *   *Challenge:* Construct a BVH over an array of 1,000 spheres by sorting and splitting them along their longest spatial axis.
*   **Module 8 Capstone Challenge:** `The Dynamic Octree` (Automatically subdivide 3D space to organize 10,000+ points).

---

### Module 9: Simplicial Complexes & Robust Topology
*   **Topic 1: Simplexes**
    *   *Subject:* 0-simplex (Point), 1-simplex (Edge), 2-simplex (Triangle), 3-simplex (Tetrahedron), and matrix volume calculation.
    *   *Challenge:* Calculate the exact scalar volume of a 3D Tetrahedron using a 4x4 determinant.
*   **Topic 2 & 3: Circumcircle Criteria & Delaunay Triangulation**
    *   *Subject:* The Empty Circumcircle criteria, max-min angle optimization, and Bowyer-Watson incremental insertion.
    *   *Challenge:* Implement the Bowyer-Watson algorithm to generate a valid Delaunay triangulation of a 2D point cloud.
*   **Topic 4: Voronoi Duality**
    *   *Subject:* Definition of Voronoi cells and extracting Voronoi dual vertices from Delaunay triangle circumcenters.
    *   *Challenge:* Take the output of your Delaunay triangulation and connect the circumcenters of adjacent triangles to draw the Voronoi cell diagram.
*   **Topic 5 & 6: Floating-Point Errors & Robust Geometric Predicates**
    *   *Subject:* IEEE 754 precision limits, catastrophic cancellation, and Jonathan Shewchuk's exact arithmetic determinants (`orient2d`, `incircle`).
    *   *Challenge:* Create a test case where 3 points are almost collinear ($10^{-16}$ variance). Show how standard floats fail `orient2d`, and implement exact arithmetic to fix it.
*   **Module 9 Capstone Challenge:** `Robust Delaunay Triangulation` (Generate a 2D mesh using exact arithmetic so flat triangles don't crash).

---

### Module 10: Differential Geometry & Vector Calculus
*   **Topic 1: Scalar vs. Vector Fields**
    *   *Subject:* Field definitions ($f(x,y,z)$ vs. $\vec{v}(x,y,z)$), level sets, and isosurfaces.
    *   *Challenge:* Create a 2D procedural Grid holding a Vector field simulating a vortex: $\vec{v}(x,y) = (-y, x)$.
*   **Topic 2 & 3: The Del Operator ($\nabla$) & Gradient ($\nabla f$)**
    *   *Subject:* Partial derivatives $(\frac{\partial}{\partial x}, \frac{\partial}{\partial y}, \frac{\partial}{\partial z})$, gradient vector fields, and steepest ascent.
    *   *Challenge:* Given a 2D scalar heightmap, compute the discrete Gradient vector at every cell to generate a 3D Normal Map image.
*   **Topic 4: The Divergence ($\nabla \cdot \vec{v}$)**
    *   *Subject:* Dot product of Del with a vector field, sources (positive), sinks (negative), and incompressibility ($\nabla \cdot \vec{v} = 0$).
    *   *Challenge:* For a 2D velocity vector grid, calculate the net flow (Divergence) entering or leaving a specific cell $(i, j)$.
*   **Topic 5: The Curl ($\nabla \times \vec{v}$)**
    *   *Subject:* Cross product of Del with a vector field, vorticity, and fluid element rotation.
    *   *Challenge:* For a 2D velocity grid, calculate the scalar curl (vorticity) at cell $(i,j)$ to determine local rotational speed.
*   **Topic 6 & 7: Stokes' & Gauss's Divergence Theorems**
    *   *Subject:* $\iint_S (\nabla \times \vec{F}) \cdot d\vec{S} = \oint_C \vec{F} \cdot d\vec{r}$ and $\iiint_V (\nabla \cdot \vec{F}) dV = \iint_S \vec{F} \cdot d\vec{A}$.
    *   *Challenge:* Numerically verify Gauss's theorem on a 10x10 grid by summing the Divergence of all 100 cells and comparing it to the flux crossing the 40 border edges.

---

### Module 11: Discrete Exterior Calculus (DEC) & Fluids
*   **Topic 1: Eulerian Grids vs. Lagrangian Particles**
    *   *Subject:* Smoothed Particle Hydrodynamics (SPH - Lagrangian) vs. Grid Solvers (Eulerian).
    *   *Challenge:* Compare tracking density by moving particles (Lagrangian) versus updating a static density grid (Eulerian advection).
*   **Topic 2: MAC Grids & Staggered Variables**
    *   *Subject:* Marker-and-Cell (MAC) grid layout, pressure at cell centers, and velocity components on cell faces (preventing checkerboard instability).
    *   *Challenge:* Set up a MAC grid struct where `pressure[i,j]` is at the center, but `velocity_x[i,j]` lives on the vertical cell faces.
*   **Topic 3: Discrete Laplacian ($\nabla^2$)**
    *   *Subject:* The divergence of the gradient ($\nabla \cdot \nabla f$) and the 5-point Finite Difference Method (FDM) stencil.
    *   *Challenge:* Implement a 5-point discrete Laplacian stencil ($\nabla^2 f \approx f_{i+1,j} + f_{i-1,j} + f_{i,j+1} + f_{i,j-1} - 4f_{i,j}$) to simulate heat diffusion across a grid.
*   **Topic 4: Fluid Advection**
    *   *Subject:* Semi-Lagrangian advection (tracing particles backward in time) and BFECC error compensation.
    *   *Challenge:* Implement a Semi-Lagrangian advection step to move smoke density through a velocity field.
*   **Topic 5: Pressure Projection & Poisson Equation**
    *   *Subject:* Helmholtz-Hodge decomposition, Poisson equation ($\nabla^2 p = \frac{\rho}{\Delta t} \nabla \cdot \vec{v}$), and Jacobi / Gauss-Seidel iterative solvers.
    *   *Challenge:* Implement the Jacobi Iteration algorithm. Run it 50 times over your velocity grid to solve for pressure and force the fluid to become incompressible ($\nabla \cdot \vec{v} = 0$).
*   **Module 11 Capstone Challenge:** `Eulerian Fluid Incompressibility Solver` (Use the discrete Laplacian to force exactly 0 divergence in a fluid grid).

---

## Complete Formula Reference Cheat Sheet

### A. Triangles, Vectors & Quaternions
*   **Triangle Area (Heron's):** $A = \sqrt{s(s-a)(s-b)(s-c)} \quad \text{where } s = \frac{a+b+c}{2}$
*   **Barycentric Coordinates:** $P = uA + vB + wC \quad (u+v+w=1, \, u,v,w \ge 0)$
*   **Dot Product:** $\vec{u} \cdot \vec{v} = u_x v_x + u_y v_y + u_z v_z = |\vec{u}||\vec{v}|\cos\theta$
*   **Cross Product (3D):** $\vec{u} \times \vec{v} = (u_y v_z - u_z v_y, \, u_z v_x - u_x v_z, \, u_x v_y - u_y v_x)$
*   **2D Cross Product Determinant:** $\text{Cross}(A,B,C) = (B_x - A_x)(C_y - A_y) - (B_y - A_y)(C_x - A_x)$
*   **Quaternion Derivative:** $\frac{dq}{dt} = \frac{1}{2} \omega q$

### B. Topology & Field Operators
*   **Euler Characteristic:** $\chi = V - E + F = 2 - 2g \quad (g = \text{genus/holes})$
*   **Pick's Theorem:** $\text{Area} = I + \frac{B}{2} - 1$
*   **Gradient (2D):** $\nabla f = \left( \frac{\partial f}{\partial x}, \, \frac{\partial f}{\partial y} \right)$
*   **Divergence (2D):** $\nabla \cdot \vec{v} = \frac{\partial v_x}{\partial x} + \frac{\partial v_y}{\partial y}$
*   **Gauss's Divergence Theorem:** $\iiint_V (\nabla \cdot \vec{F}) \, dV = \iint_{\partial V} (\vec{F} \cdot \hat{n}) \, dS$



