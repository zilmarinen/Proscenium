//
//  FrameUniform.swift
//  Proscenium
//
//  Created by Zack Brown on 04/12/2026.
//

import simd

internal struct FrameUniform {
    
    internal var lattice: simd_float1 = 1.0
    internal var drawGrid: simd_float1 = 1.0
    
    internal var viewProjection: simd_float4x4 = matrix_identity_float4x4
    
    internal var inverseViewProjection: simd_float4x4 = matrix_identity_float4x4
}
