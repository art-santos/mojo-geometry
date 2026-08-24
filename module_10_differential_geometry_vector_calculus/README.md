# Module 10: Differential Geometry & Vector Calculus

## Topics & Challenges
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
