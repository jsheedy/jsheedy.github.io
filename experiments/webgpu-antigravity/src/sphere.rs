use bytemuck::{Pod, Zeroable};
use rand::Rng;

#[repr(C)]
#[derive(Clone, Copy, Debug, Pod, Zeroable)]
pub struct Vertex {
    pub position: [f32; 3],
}

pub fn generate_sphere(radius: f32, count: u32) -> Vec<Vertex> {
    let mut rng = rand::thread_rng();
    let mut vertices = Vec::with_capacity(count as usize);

    for _ in 0..count {
        // Uniform random point on sphere using Gaussian approach or simple normalized vector
        // Let's use simple normalized vector logic
        let x: f32 = rng.gen_range(-1.0..1.0);
        let y: f32 = rng.gen_range(-1.0..1.0);
        let z: f32 = rng.gen_range(-1.0..1.0);
        
        // This is rejection sampling for uniform inside sphere, 
        // but let's normalize to get uniform *surface* or near surface.
        // For visual, just normalizing is enough to put on surface.
        let len = (x*x + y*y + z*z).sqrt();
        if len == 0.0 {
            continue; 
        }
        
        vertices.push(Vertex {
            position: [
                (x / len) * radius,
                (y / len) * radius,
                (z / len) * radius,
            ],
        });
    }
    vertices
}
