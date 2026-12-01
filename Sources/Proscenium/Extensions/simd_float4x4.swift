//
//  simd_float4x4.swift
//  Proscenium
//
//  Created by Zack Brown on 29/11/2026.
//

import simd

internal extension simd_float4x4 {
    
    init(lookAt eye: simd_float3,
         target: simd_float3,
         up: simd_float3) {
        
        let f = normalize(target - eye)
        let s = normalize(cross(f, up))
        let u = cross(s, f)
                
        self.init(columns: (.init(s.x, u.x, -f.x, 0.0),
                            .init(s.y, u.y, -f.y, 0.0),
                            .init(s.z, u.z, -f.z, 0.0),
                            .init(-dot(s, eye), -dot(u, eye), dot(f, eye), 1.0)))
    }
    
    init(ortho viewport: simd_float2,
         near: simd_float1,
         far: simd_float1,
         lattice: simd_float1) {
        
        let halfSize = viewport / 2.0 / Float(lattice)
        
        let left = -halfSize.x
        let right = halfSize.x
        let bottom = -halfSize.y
        let top = halfSize.y
                
        let sx = 2.0 / (right - left)
        let sy = 2.0 / (top - bottom)
        let sz = 1.0 / (near - far)
                
        let tx = (left + right) / (left - right)
        let ty = (top + bottom) / (bottom - top)
        let tz = near / (near - far)
        
        self.init(columns: (.init(sx, 0.0, 0.0, 0.0),
                            .init(0.0, sy, 0.0, 0.0),
                            .init(0.0, 0.0, sz, 0.0),
                            .init(tx, ty, tz, 1.0)))
    }
}

internal extension simd_float4x4 {
    
    mutating func set(translation position: simd_float3) {
        
        columns.3 = SIMD4<Float>(position, 1.0)
    }
}
