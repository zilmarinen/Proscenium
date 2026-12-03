//
//  TransformComponent.swift
//  Proscenium
//
//  Created by Zack Brown on 03/12/2026.
//

import simd

public class TransformComponent: @MainActor Component {
    
    public static var componentID: String { "Transform" }
    
    public var position: SIMD3<Float>
    
    public init(_ position: SIMD3<Float> = .zero) {
        
        self.position = position
    }
}

internal extension TransformComponent {
    
    var matrix: matrix_float4x4 {
        
        var transform = matrix_identity_float4x4
        
        transform.set(translation: position)
        
        return transform
    }
}
