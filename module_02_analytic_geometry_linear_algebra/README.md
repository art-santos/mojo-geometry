# Module 2: Analytic Geometry & Linear Algebra

## Topics & Challenges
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

## Capstone Challenge
*   **The Transform Hierarchy:** Build a `Matrix4x4` struct to translate and rotate 3D points.
