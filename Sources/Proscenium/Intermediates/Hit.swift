//
//  Hit.swift
//  Proscenium
//
//  Created by Zack Brown on 29/11/2026.
//

import Deltille
import Euclid

public struct Hit {
    
    public let vector: Vector
    
    public let tile: Triangle
    public let vertex: Triangle.Vertex
    
    public init(_ vector: Vector,
                _ lattice: Double = 1.0) {
        
        let triangle = Triangle(vector,
                                lattice)
        
        self.vector = vector
        
        self.tile = triangle
        self.vertex = triangle.closest(vertex: vector,
                                       .tile,
                                       lattice)
    }
}
