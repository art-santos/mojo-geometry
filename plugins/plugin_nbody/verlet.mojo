from sim_core.memory.buffer import ParticleBuffer2D
from plugins.plugin_nbody.forces import compute_lennard_jones_forces

def step_velocity_verlet(mut particles: ParticleBuffer2D, dt: Float64, epsilon: Float64, sigma: Float64):
    var n = particles.count
    var half_dt = 0.5 * dt

    # 1. Update velocities by half-step and positions by full step
    for i in range(n):
        var inv_m = 1.0 / particles.mass[i]
        particles.vel_x[i] += half_dt * particles.force_x[i] * inv_m
        particles.vel_y[i] += half_dt * particles.force_y[i] * inv_m

        particles.pos_x[i] += particles.vel_x[i] * dt
        particles.pos_y[i] += particles.vel_y[i] * dt

    # 2. Recompute forces at new positions
    compute_lennard_jones_forces(particles, epsilon, sigma)

    # 3. Update velocities by remaining half-step
    for i in range(n):
        var inv_m = 1.0 / particles.mass[i]
        particles.vel_x[i] += half_dt * particles.force_x[i] * inv_m
        particles.vel_y[i] += half_dt * particles.force_y[i] * inv_m
