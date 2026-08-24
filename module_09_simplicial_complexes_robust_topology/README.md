# Module 9: Simplicial Complexes & Robust Topology

## Topics & Challenges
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

## Capstone Challenge
*   **Robust Delaunay Triangulation:** Generate a 2D mesh using exact arithmetic so flat triangles don't crash.
