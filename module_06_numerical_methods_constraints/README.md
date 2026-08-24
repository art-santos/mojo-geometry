# Module 6: Numerical Methods & Constraints

## Topics & Challenges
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

## Capstone Challenge
*   **The Joint Constraint:** Project colliding velocities via a Jacobian matrix so objects bounce perfectly without gaining energy.
