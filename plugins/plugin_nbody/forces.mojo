from sim_core.memory.buffer import ParticleBuffer2D

def compute_lennard_jones_forces(mut particles: ParticleBuffer2D, epsilon: Float64, sigma: Float64):
    var n = particles.count
    var sig6 = sigma ** 6
    var sig12 = sig6 * sig6

    particles.clear_forces()

    for i in range(n):
        var px_i = particles.pos_x[i]
        var py_i = particles.pos_y[i]

        for j in range(i + 1, n):
            var dx = particles.pos_x[j] - px_i
            var dy = particles.pos_y[j] - py_i
            var r2 = dx * dx + dy * dy
            
            # Avoid divide-by-zero or singularity at zero distance
            if r2 > 1e-12:
                var r6 = r2 * r2 * r2
                var inv_r2 = 1.0 / r2
                
                # F_mag = 24 * epsilon * (2 * (sigma^12 / r^12) - (sigma^6 / r^6)) / r2
                var term1 = 2.0 * sig12 / (r6 * r6)
                var term2 = sig6 / r6
                var f_mag = 24.0 * epsilon * (term1 - term2) * inv_r2

                var fx = f_mag * dx
                var fy = f_mag * dy

                particles.force_x[i] -= fx
                particles.force_y[i] -= fy
                particles.force_x[j] += fx
                particles.force_y[j] += fy
