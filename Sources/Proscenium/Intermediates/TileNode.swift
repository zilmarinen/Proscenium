//
//  TileNode.swift
//  Proscenium
//
//  Created by Zack Brown on 29/11/2026.
//

import Deltille
import simd

open class TileNode<T: Tile>: Node {
    
    internal enum CodingKeys: CodingKey {
        
        case lattice
        case tile
        case scale
    }
    
    public let tile: T
    public let scale: Scale
    open var lattice: Double
    
    internal init(_ tile: T,
                  _ scale: Scale,
                  _ lattice: Double) {
        
        self.tile = tile
        self.scale = scale
        self.lattice = lattice
        
        super.init()
        
        updateTransform()
    }
    
    public required init(from decoder: any Decoder) throws {
        
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        self.tile = try container.decode(T.self,
                                         forKey: .tile)
        
        self.scale = try container.decode(Scale.self,
                                          forKey: .scale)
        
        self.lattice = try container.decode(Double.self,
                                            forKey: .lattice)
        
        try super.init(from: decoder)
        
        updateTransform()
    }
    
    override public func encode(to encoder: any Encoder) throws {
        
        var container = encoder.container(keyedBy: CodingKeys.self)
        
        try container.encode(tile,
                             forKey: .tile)
        
        try container.encode(scale,
                             forKey: .scale)
        
        try container.encode(lattice,
                             forKey: .lattice)
    }
    
    override public func hash(into hasher: inout Hasher) {
        
        hasher.combine(tile)
        hasher.combine(scale)
        hasher.combine(lattice)
    }
    
    override func updateTransform() {
        
        switch scale {

        case .tile:
            
            let vector = tile.vertex.vector(lattice)
            
            transform.set(translation: .init(vector))
            
        case .chunk:
            
            let origin = tile.transpose(scale,
                                        .tile)
            
            let vector = tile.vertex.vector(lattice) - origin.vertex.vector(lattice)
            
            transform.set(translation: .init(vector))
            
        case .region:
            
            let origin = tile.transpose(scale,
                                        .tile)
            
            let vector = origin.vertex.vector(lattice)
            
            transform.set(translation: .init(vector))
        }
    }
}

public extension TileNode {
    
    static func == (lhs: TileNode,
                    rhs: TileNode) -> Bool {
        
        lhs.tile == rhs.tile &&
        lhs.scale == rhs.scale &&
        lhs.lattice == rhs.lattice
    }
}
