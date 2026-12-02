//
//  Vertex.swift
//  Proscenium
//
//  Created by Zack Brown on 02/12/2026.
//

import simd

public struct Vertex: Codable {
    
    public let position: SIMD3<Float>
    public let color: SIMD4<Float>
    
    public init(_ position: SIMD3<Float>,
                _ color: SIMD4<Float>) {
        
        self.position = position
        self.color = color
    }
}
