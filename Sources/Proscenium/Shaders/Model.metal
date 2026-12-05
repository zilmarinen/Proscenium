//
//  Model.metal
//  Proscenium
//
//  Created by Zack Brown on 27/11/2026.
//

#include "Proscenium.metal"

#ifndef PROSCENIUM_MODEL
#define PROSCENIUM_MODEL

// MARK: Model Vertex

vertex VertexOut modelVertex(VertexIn in [[stage_in]],
                             constant FrameUniform &frame [[buffer(0)]],
                             constant ObjectUniform &object [[buffer(1)]],
                             constant float &lattice [[buffer(3)]]) {
    
    float4 world = object.model * float4(in.position, 1.0);
    
    return { .position = frame.viewProjection * world,
             .color = in.color };
}

// MARK: Model Fragment

fragment float4 modelFragment(FragmentIn in [[stage_in]]) {

    return in.color;
}

#endif
