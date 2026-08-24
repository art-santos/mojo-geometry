# Module 7: Graph Topology & Discrete Manifolds

## Topics & Challenges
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

## Capstone Challenge
*   **Half-Edge Mesh Structure:** Build a Doubly Connected Edge List for $O(1)$ topological traversal.
