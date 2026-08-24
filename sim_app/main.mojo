from sim_core.types import Vector2D
from sim_core.memory.buffer import ParticleBuffer2D
from sim_core.time.clock import SimulationClock
from plugins.plugin_nbody.forces import compute_lennard_jones_forces
from plugins.plugin_nbody.verlet import step_velocity_verlet

def main():
    print("=== Multiphysics Framework: 2D Atom Simulation ===")
    
    # Initialize a particle buffer for atoms
    var particles = ParticleBuffer2D()
    
    # Add initial atoms in a 2D grid configuration
    particles.add_particle(0.0, 0.0, 0.1, 0.0, 1.0)
    particles.add_particle(1.5, 0.0, -0.1, 0.0, 1.0)
    particles.add_particle(0.75, 1.3, 0.0, -0.05, 1.0)
    
    print("Initial Particle Positions:")
    for i in range(particles.count):
        print("Atom", i, "- Pos: (", particles.pos_x[i], ",", particles.pos_y[i], ") | Vel: (", particles.vel_x[i], ",", particles.vel_y[i], ")")
    
    var clock = SimulationClock(0.005)
    var epsilon = 1.0
    var sigma = 1.0
    
    # Compute initial forces
    compute_lennard_jones_forces(particles, epsilon, sigma)
    
    # Run simulation loop for 10 steps
    print("\nRunning simulation steps...")
    for _ in range(10):
        step_velocity_verlet(particles, clock.dt, epsilon, sigma)
        clock.advance()
        print("Step", clock.step, "Time:", clock.time, "| Atom 0 Pos: (", particles.pos_x[0], ",", particles.pos_y[0], ")")
        
    print("\nFinal Particle Positions after 10 steps:")
    for i in range(particles.count):
        print("Atom", i, "- Pos: (", particles.pos_x[i], ",", particles.pos_y[i], ")")
