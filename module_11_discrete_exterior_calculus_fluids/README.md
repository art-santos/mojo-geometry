# Module 11: Discrete Exterior Calculus (DEC) & Fluids

## Topics & Challenges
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

## Capstone Challenge
*   **Eulerian Fluid Incompressibility Solver:** Use the discrete Laplacian to force exactly 0 divergence in a fluid grid.
