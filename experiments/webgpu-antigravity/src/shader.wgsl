struct VertexInput {
    @location(0) position: vec3<f32>,
};

struct VertexOutput {
    @builtin(position) clip_position: vec4<f32>,
};

@vertex
fn vs_main(
    model: VertexInput,
) -> VertexOutput {
    var out: VertexOutput;
    // Simple orthographic or perspective projection could be added here.
    // For now, we assume coordinates are already in clip space or we just divide by Z if we want.
    // Let's just output raw coordinates with w=1.0 for a "flat" view, 
    // but typically we want some perspective.
    // For a simple sphere cloud, let's just project simply.
    // Actually, let's keep it really simple: z is depth.
    
    // We expect input positions roughly -1 to 1.
    // We shrink them a bit to fit on screen.
    out.clip_position = vec4<f32>(model.position.x * 0.8, model.position.y * 0.8, model.position.z * 0.5, 1.0);
    return out;
}

@fragment
fn fs_main(in: VertexOutput) -> @location(0) vec4<f32> {
    return vec4<f32>(1.0, 1.0, 1.0, 1.0);
}
