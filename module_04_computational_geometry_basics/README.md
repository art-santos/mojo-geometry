# Module 4: Computational Geometry Basics

## Topics & Challenges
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

## Capstone Challenge
*   **Ray-Triangle Intersection:** Implement the Möller–Trumbore algorithm.
