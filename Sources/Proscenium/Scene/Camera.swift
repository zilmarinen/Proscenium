//
//  Camera.swift
//  Proscenium
//
//  Created by Zack Brown on 29/11/2026.
//

import Euclid
import simd

public struct Camera: Codable {
    
    internal var position: simd_float3 = .zero
    
    internal var viewport: simd_float2 = .zero
    
    internal var near: simd_float1 = 0.1
    internal var far: simd_float1 = 100.0
    
    internal var lattice: simd_float1 = 1.0
}

internal extension Camera {
    
    // MARK: Bounds
    
    var bounds: Bounds {
        
        let halfSize = viewport / 2.0 / Float(lattice)
        
        let min = Vector(Double(position.x - halfSize.x),
                         Double(near),
                         Double(position.z - halfSize.y))
        
        let max = Vector(Double(position.x + halfSize.x),
                         Double(far),
                         Double(position.z + halfSize.y))
        
        return .init(min: min,
                     max: max)
    }
    
    // MARK: Matrices
    
    var projection: simd_float4x4 {
        
        .init(ortho: viewport,
              near: near,
              far: far,
              lattice: lattice)
    }
    
    var view: simd_float4x4 {
        
        let eye: simd_float3 = .init(position.x, far - near, position.z)
        let target: simd_float3 = .init(position.x, 0.0, position.z)
        let up: simd_float3 = .init(0.0, 0.0, -1.0)
        
        return .init(lookAt: eye,
                     target: target,
                     up: up)
    }
    
    var viewProjection: simd_float4x4 {
        
        projection * view
    }
}
