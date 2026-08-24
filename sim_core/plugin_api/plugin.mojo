from sim_core.memory.buffer import ParticleBuffer2D

trait ForcePlugin:
    def compute(mut self, mut particles: ParticleBuffer2D):
        ...

trait IntegratorPlugin:
    def step(mut self, mut particles: ParticleBuffer2D, dt: Float64):
        ...
