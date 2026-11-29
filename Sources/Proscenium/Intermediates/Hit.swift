//
//  Hit.swift
//  Proscenium
//
//  Created by Zack Brown on 29/11/2026.
//

import Deltille
import Euclid

public struct Hit {
    
    public struct Hex {
        
        public let tile: Hexagon
        public let vertex: Hexagon.Vertex
    }
    
    public struct Tri {
        
        public let tile: Triangle
        public let vertex: Triangle.Vertex
    }
    
    public let vector: Vector
    
    public let triangle: Tri
    public let hexagon: Hex
    
    public init(_ vector: Vector,
                _ lattice: Double = 1.0) {
        
        let hexagon = Hexagon(vector,
                              lattice)
        
        let triangle = Triangle(vector,
                                lattice)
        
        self.vector = vector
        
        self.hexagon = .init(tile: hexagon,
                             vertex: hexagon.closest(vertex: vector,
                                                     .tile,
                                                     lattice))
        
        self.triangle = .init(tile: triangle,
                              vertex: triangle.closest(vertex: vector,
                                                       .tile,
                                                       lattice))
    }
}
