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
    
    public init(_ tile: T,
                _ scale: Scale) {
        
        self.tile = tile
        self.scale = scale
    }
}

internal extension BoundingVolumeComponent {
    
    func intersects(_: Bounds) -> Bool {
        
        // TODO: visibility culling using bounds and bounding volume
        true
    }
}
