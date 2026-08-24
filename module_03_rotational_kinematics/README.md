# Module 3: Rotational Kinematics

## Topics & Challenges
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

## Capstone Challenge
*   **The Quaternion Rotor:** Smoothly interpolate between two 3D orientations without gimbal lock.
