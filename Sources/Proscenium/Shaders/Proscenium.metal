//
//  Proscenium.metal
//  Proscenium
//
//  Created by Zack Brown on 20/11/2026.
//

#ifndef PROSCENIUM
#define PROSCENIUM

#include <metal_stdlib>
using namespace metal;

// MARK: Fragment

struct FragmentIn {
    
    float4 color;
};

// MARK: Frame Uniform

struct FrameUniform {
    
    float lattice;
    float drawGrid;
    
    float4x4 viewProjection;
    
    float4x4 inverseViewProjection;
};

// MARK: Object Uniform

struct ObjectUniform {
    
    float4x4 model;
};

// MARK: Vertex

struct VertexIn {
    
    float3 position [[attribute(0)]];
    float4 color [[attribute(1)]];
};

struct VertexOut {
    
    float4 position [[position]];
    float4 color;
};

#endif
