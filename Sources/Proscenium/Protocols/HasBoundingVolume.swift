//
//  HasBoundingVolume.swift
//  Proscenium
//
//  Created by Zack Brown on 01/12/2026.
//

import Deltille

public protocol HasBoundingVolume: Node {
    
    associatedtype T: Tile
    
    var boundingVolume: BoundingVolumeComponent<T> { get }
}
