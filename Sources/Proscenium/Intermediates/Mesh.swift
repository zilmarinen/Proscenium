//
//  Mesh.swift
//  Proscenium
//
//  Created by Zack Brown on 02/12/2026.
//

import simd

public struct Mesh: Codable {
    
    public let vertices: [Vertex]
    
    public init(_ vertices: [Vertex]) {
        
        self.vertices = vertices
    }
}

public extension Mesh {
    
    var vertexCount: Int {
        
        vertices.count
    }
    
    var isEmpty: Bool {
        
        vertices.isEmpty
    }
    
    var length: Int {
        
        vertexCount * MemoryLayout<Vertex>.stride
    }
}
