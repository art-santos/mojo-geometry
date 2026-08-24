# Module 5: Advanced Collision Math

## Topics & Challenges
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

## Capstone Challenge
*   **The GJK Solver:** Determine if two arbitrary 3D convex shapes intersect and return MTV.
