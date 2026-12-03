//
//  BoundingVolumeComponent.swift
//  Proscenium
//
//  Created by Zack Brown on 02/12/2026.
//

import Deltille
import Euclid

public struct BoundingVolumeComponent<T: Tile>: @MainActor Component {
    
    public static var componentID: String { "\(T.self)Bounds" }
    
    public let tile: T
    public let scale: Scale
    public var lattice: Double
    
    public init(_ tile: T,
                _ scale: Scale,
                _ lattice: Double) {
        
        self.tile = tile
        self.scale = scale
        self.lattice = lattice
    }
}

internal extension BoundingVolumeComponent {
    
    func intersects(_: Bounds) -> Bool {
        
        // TODO: visibility culling using bounds and bounding volume
        true
    }
}
