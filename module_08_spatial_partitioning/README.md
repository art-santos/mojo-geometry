# Module 8: Spatial Partitioning

## Topics & Challenges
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

## Capstone Challenge
*   **The Dynamic Octree:** Automatically subdivide 3D space to organize 10,000+ points.
