//
//  Camera.swift
//  Proscenium
//
//  Created by Zack Brown on 29/11/2026.
//

import Deltille
import Euclid
import simd

public class Camera: Node {
    
    internal var viewport: simd_float2 = .zero
    
    internal var near: simd_float1 = 0.1
    internal var far: simd_float1 = 10.0
}

internal extension Camera {
    
    // MARK: Bounds
    
    var bounds: Bounds {
        
        let halfSize = viewport / 2.0 / Float(lattice.lattice)
        
        let min = Vector(Double(transform.position.x - halfSize.x),
                         Double(near),
                         Double(transform.position.z - halfSize.y))
        
        let max = Vector(Double(transform.position.x + halfSize.x),
                         Double(far),
                         Double(transform.position.z + halfSize.y))
        
        return .init(min: min,
                     max: max)
    }
    
    // MARK: Matrices
    
    var projection: simd_float4x4 {
        
        .init(ortho: viewport,
              near: near,
              far: far,
              lattice: Float(lattice.lattice))
    }
    
    var view: simd_float4x4 {
        
        let eye: simd_float3 = .init(transform.position.x, far - near, transform.position.z)
        let target: simd_float3 = .init(transform.position.x, 0.0, transform.position.z)
        let up: simd_float3 = .init(0.0, 0.0, -1.0)
        
        return .init(lookAt: eye,
                     target: target,
                     up: up)
    }
    
    var viewProjection: simd_float4x4 {
        
        projection * view
    }
    
    // MARK: Tile
    
    var region: Triangle {
        
        let origin = Triangle(.init(transform.position),
                              Double(lattice.lattice))
        
        return origin.transpose(.tile,
                                .region)
    }
}
